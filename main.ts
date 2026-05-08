import { NestFactory } from '@nestjs/core';
import { Controller, Post, Body, Injectable, Module } from '@nestjs/common';
import { TypeOrmModule, InjectRepository } from '@nestjs/typeorm';
import { Repository, Entity, PrimaryGeneratedColumn, Column, CreateDateColumn } from 'typeorm';
import Stripe from 'stripe';

@Entity('appointments')
export class Appointment {
  @PrimaryGeneratedColumn('uuid')
  id: string;
  @Column()
  spotId: string;
  @Column('int')
  amount: number;
  @Column()
  stripeAccountId: string;
  @Column({ default: 'pending' })
  status: string;
  @CreateDateColumn()
  createdAt: Date;
}

@Injectable()
export class SpotsService {
  constructor(
    @InjectRepository(Appointment)
    private repo: Repository<Appointment>,
  ) {}

  async create(dto: any) {
    const stripe = new Stripe(process.env.STRIPE_SECRET_KEY || '', { apiVersion: '2023-10-16' });
    const fee = Math.round(dto.amount * 0.15);
    const pi = await stripe.paymentIntents.create({
      amount: dto.amount,
      currency: 'brl',
      application_fee_amount: fee,
    }, { stripeAccount: dto.stripeAccountId });

    const appointment = this.repo.create({ ...dto, status: 'pending' });
    return this.repo.save(appointment).then(() => ({ clientSecret: pi.client_secret }));
  }
}

@Controller('spots')
export class SpotsController {
  constructor(private service: SpotsService) {}
  @Post('agendamentos')
  create(@Body() dto: any) { return this.service.create(dto); }
}

@Module({
  imports: [
    TypeOrmModule.forRoot({
      type: 'postgres',
      host: process.env.DB_HOST,
      port: 5432,
      username: process.env.DB_USERNAME,
      password: process.env.DB_PASSWORD,
      database: process.env.DB_DATABASE,
      entities: [Appointment],
      synchronize: true,
    }),
    TypeOrmModule.forFeature([Appointment]),
  ],
  controllers: [SpotsController],
  providers: [SpotsService],
})
export class AppModule {}

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  await app.listen(3000);
}
bootstrap();
