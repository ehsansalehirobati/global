import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import type { BigInt } from '@prisma/client/runtime/library';

/**
 * Account balance — stored as integer minor units (toman). Financial arithmetic uses BIGINT.
 * Never use Number/float for money.
 */
@Injectable()
export class AccountService {
  constructor(private readonly prisma: PrismaService) {}

  async getBalance(userId: number): Promise<bigint> {
    const acct = await this.prisma.account.findUnique({ where: { userId } });
    return acct ? BigInt(acct.balanceMinorUnits) : BigInt(0);
  }

  async credit(userId: number, amountMinorUnits: bigint, idempotencyKey: string): Promise<void> {
    if (amountMinorUnits <= BigInt(0)) throw new Error('amount must be positive');
    await this.prisma.$transaction(async (tx) => {
      await tx.account.update({
        where: { userId },
        data: { balanceMinorUnits: { increment: amountMinorUnits } },
      });
      await tx.transaction.create({
        data: { userId, amountMinorUnits, type: 'credit', idempotencyKey },
      });
    });
  }
}