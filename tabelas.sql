-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.aluno (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  nome text NOT NULL,
  turma_id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  CONSTRAINT aluno_pkey PRIMARY KEY (id),
  CONSTRAINT aluno_turma_id_fkey FOREIGN KEY (turma_id) REFERENCES public.turma(id)
);
CREATE TABLE public.turma (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  nome text NOT NULL,
  CONSTRAINT turma_pkey PRIMARY KEY (id)
);
CREATE TABLE public.professor (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  nome text NOT NULL,
  materia_id bigint,
  CONSTRAINT professor_pkey PRIMARY KEY (id),
  CONSTRAINT professor_materia_id_fkey FOREIGN KEY (materia_id) REFERENCES public.materia(id)
);
CREATE TABLE public.materia (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  nome text NOT NULL,
  CONSTRAINT materia_pkey PRIMARY KEY (id)
);
CREATE TABLE public.empresa (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  nome text NOT NULL,
  CONSTRAINT empresa_pkey PRIMARY KEY (id)
);
CREATE TABLE public.funcionarios (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  nome text NOT NULL,
  empresa_id bigint,
  CONSTRAINT funcionarios_pkey PRIMARY KEY (id),
  CONSTRAINT funcionarios_empresa_id_fkey FOREIGN KEY (empresa_id) REFERENCES public.empresa(id)
);
