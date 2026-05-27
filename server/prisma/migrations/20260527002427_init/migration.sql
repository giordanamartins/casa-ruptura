-- CreateEnum
CREATE TYPE "Role" AS ENUM ('ADMIN', 'RESIDENTE', 'GUEST');

-- CreateEnum
CREATE TYPE "ModalidadeFinanceira" AS ENUM ('PERCENTUAL', 'ALUGUEL_FIXO');

-- CreateEnum
CREATE TYPE "CategoriaServico" AS ENUM ('TATUAGEM', 'PIERCING');

-- CreateEnum
CREATE TYPE "TipoEspecial" AS ENUM ('PADRAO', 'TROCA_RESIDENTE', 'PROC_RAPIDO');

-- CreateEnum
CREATE TYPE "StatusAgendamento" AS ENUM ('AGENDADO', 'CONFIRMADO', 'CONCLUIDO', 'CANCELADO', 'FALTOU');

-- CreateEnum
CREATE TYPE "TipoTransacao" AS ENUM ('ENTRADA', 'REPASSE', 'ALUGUEL', 'DESPESA', 'AVULSO');

-- CreateEnum
CREATE TYPE "MetodoPagamento" AS ENUM ('DINHEIRO', 'PIX', 'CARTAO');

-- CreateTable
CREATE TABLE "ruptura_users" (
    "id" TEXT NOT NULL,
    "nome" VARCHAR(150) NOT NULL,
    "email" VARCHAR(150) NOT NULL,
    "senha_hash" VARCHAR(255) NOT NULL,
    "role" "Role" NOT NULL,
    "modalidade_financeira" "ModalidadeFinanceira",
    "percentual_studio" DECIMAL(5,2),
    "aluguel_fixo_mensal" DECIMAL(10,2),
    "ativo" BOOLEAN NOT NULL DEFAULT true,
    "criado_em" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ruptura_users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ruptura_clients" (
    "id" TEXT NOT NULL,
    "nome" VARCHAR(150) NOT NULL,
    "telefone" VARCHAR(20),
    "email" VARCHAR(150),
    "data_nascimento" DATE,
    "observacoes" TEXT,
    "criado_em" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ruptura_clients_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ruptura_service_types" (
    "id" TEXT NOT NULL,
    "nome" VARCHAR(100) NOT NULL,
    "categoria" "CategoriaServico" NOT NULL,
    "tipo_especial" "TipoEspecial" NOT NULL DEFAULT 'PADRAO',
    "duracao_minutos" INTEGER,
    "preco_minimo" DECIMAL(10,2),
    "preco_customizado" DECIMAL(10,2),
    "ativo" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "ruptura_service_types_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ruptura_appointments" (
    "id" TEXT NOT NULL,
    "client_id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "service_type_id" TEXT NOT NULL,
    "data_hora" TIMESTAMP(3) NOT NULL,
    "duracao_minutos" INTEGER,
    "status" "StatusAgendamento" NOT NULL DEFAULT 'AGENDADO',
    "valor_cobrado" DECIMAL(10,2),
    "valor_studio" DECIMAL(10,2),
    "valor_profissional" DECIMAL(10,2),
    "observacoes" TEXT,
    "criado_em" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ruptura_appointments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ruptura_transactions" (
    "id" TEXT NOT NULL,
    "appointment_id" TEXT,
    "user_id" TEXT,
    "tipo" "TipoTransacao" NOT NULL,
    "valor" DECIMAL(10,2) NOT NULL,
    "descricao" VARCHAR(255),
    "metodo_pagamento" "MetodoPagamento",
    "pago" BOOLEAN NOT NULL DEFAULT false,
    "data" DATE NOT NULL,
    "criado_em" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ruptura_transactions_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "ruptura_users_email_key" ON "ruptura_users"("email");

-- AddForeignKey
ALTER TABLE "ruptura_appointments" ADD CONSTRAINT "ruptura_appointments_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "ruptura_clients"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ruptura_appointments" ADD CONSTRAINT "ruptura_appointments_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "ruptura_users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ruptura_appointments" ADD CONSTRAINT "ruptura_appointments_service_type_id_fkey" FOREIGN KEY ("service_type_id") REFERENCES "ruptura_service_types"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ruptura_transactions" ADD CONSTRAINT "ruptura_transactions_appointment_id_fkey" FOREIGN KEY ("appointment_id") REFERENCES "ruptura_appointments"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ruptura_transactions" ADD CONSTRAINT "ruptura_transactions_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "ruptura_users"("id") ON DELETE SET NULL ON UPDATE CASCADE;
