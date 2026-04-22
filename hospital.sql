
CREATE TABLE especialidad (
                esp_codigo SMALLINT NOT NULL,
                esp_des VARCHAR(45) NOT NULL,
                CONSTRAINT especialidad_pk PRIMARY KEY (esp_codigo)
);


CREATE TABLE orden (
                ord_num SMALLINT NOT NULL,
                CONSTRAINT orden_pk PRIMARY KEY (ord_num)
);


CREATE TABLE paciente (
                pac_codigo SMALLINT NOT NULL,
                pac_ci INTEGER NOT NULL,
                pac_name VARCHAR(50) NOT NULL,
                pac_apelli VARCHAR(50) NOT NULL,
                pac_fec VARCHAR(40) NOT NULL,
                pac_direc VARCHAR(45) NOT NULL,
                pac_tel INTEGER NOT NULL,
                pac_trabaj VARCHAR(40) NOT NULL,
                pac_sex VARCHAR(40) NOT NULL,
                pac_noref VARCHAR(50) NOT NULL,
                pac_telref INTEGER NOT NULL,
                CONSTRAINT paciente_pk PRIMARY KEY (pac_codigo)
);


CREATE TABLE medico (
                med_codigo SMALLINT NOT NULL,
                med_ci INTEGER NOT NULL,
                med_name VARCHAR(50) NOT NULL,
                med_apelli VARCHAR(50) NOT NULL,
                med_tel INTEGER NOT NULL,
                med_sex VARCHAR(40) NOT NULL,
                med_nureg INTEGER NOT NULL,
                esp_codigo SMALLINT NOT NULL,
                CONSTRAINT medico_pk PRIMARY KEY (med_codigo)
);


CREATE TABLE area (
                are_codigo SMALLINT NOT NULL,
                are_des VARCHAR(45) NOT NULL,
                CONSTRAINT area_pk PRIMARY KEY (are_codigo)
);


CREATE TABLE cargo (
                car_codigo SMALLINT NOT NULL,
                car_des VARCHAR(45) NOT NULL,
                CONSTRAINT cargo_pk PRIMARY KEY (car_codigo)
);


CREATE TABLE funcionar (
                fun_cod SMALLINT NOT NULL,
                fun_name VARCHAR(50) NOT NULL,
                fun_apelli VARCHAR(50) NOT NULL,
                fun_login VARCHAR(20) NOT NULL,
                fun_con VARCHAR(20) NOT NULL,
                fun_estado CHAR(40) NOT NULL,
                car_codigo SMALLINT NOT NULL,
                are_codigo SMALLINT NOT NULL,
                fun_nivel INTEGER NOT NULL,
                CONSTRAINT fun_cod PRIMARY KEY (fun_cod)
);


CREATE TABLE agendami (
                age_cod INTEGER NOT NULL,
                fun_cod SMALLINT NOT NULL,
                age_cita INTEGER NOT NULL,
                age_fec VARCHAR(40) NOT NULL,
                age_hora VARCHAR(40) NOT NULL,
                age_estado CHAR(40) NOT NULL,
                med_codigo SMALLINT NOT NULL,
                pac_codigo SMALLINT NOT NULL,
                CONSTRAINT age_cod PRIMARY KEY (age_cod)
);


CREATE TABLE consultas (
                con_num SMALLINT NOT NULL,
                age_cod INTEGER NOT NULL,
                con_desc VARCHAR(45) NOT NULL,
                con_estu CHAR(200) NOT NULL,
                ord_num SMALLINT NOT NULL,
                CONSTRAINT consultas_pk PRIMARY KEY (con_num)
);


CREATE TABLE receta (
                rec_codigo SMALLINT NOT NULL,
                rec_detal CHAR(200) NOT NULL,
                con_num SMALLINT NOT NULL,
                CONSTRAINT receta_pk PRIMARY KEY (rec_codigo)
);


CREATE TABLE items (
                ite_numero INTEGER NOT NULL,
                ite_detalle SMALLINT NOT NULL,
                ord_num SMALLINT NOT NULL,
                rec_codigo SMALLINT NOT NULL,
                CONSTRAINT items_pk PRIMARY KEY (ite_numero)
);


ALTER TABLE medico ADD CONSTRAINT especialidad_medico_fk
FOREIGN KEY (esp_codigo)
REFERENCES especialidad (esp_codigo)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE items ADD CONSTRAINT orden_items_fk
FOREIGN KEY (ord_num)
REFERENCES orden (ord_num)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE consultas ADD CONSTRAINT orden_consultas_fk
FOREIGN KEY (ord_num)
REFERENCES orden (ord_num)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE agendami ADD CONSTRAINT paciente_agendami_fk
FOREIGN KEY (pac_codigo)
REFERENCES paciente (pac_codigo)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE agendami ADD CONSTRAINT medico_agendami_fk
FOREIGN KEY (med_codigo)
REFERENCES medico (med_codigo)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE funcionar ADD CONSTRAINT area_funcionar_fk
FOREIGN KEY (are_codigo)
REFERENCES area (are_codigo)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE funcionar ADD CONSTRAINT cargo_funcionar_fk
FOREIGN KEY (car_codigo)
REFERENCES cargo (car_codigo)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE agendami ADD CONSTRAINT funcionar_agendami_fk
FOREIGN KEY (fun_cod)
REFERENCES funcionar (fun_cod)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE consultas ADD CONSTRAINT agendami_consultas_fk
FOREIGN KEY (age_cod)
REFERENCES agendami (age_cod)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE receta ADD CONSTRAINT consultas_receta_fk
FOREIGN KEY (con_num)
REFERENCES consultas (con_num)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;

ALTER TABLE items ADD CONSTRAINT receta_items_fk
FOREIGN KEY (rec_codigo)
REFERENCES receta (rec_codigo)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;
