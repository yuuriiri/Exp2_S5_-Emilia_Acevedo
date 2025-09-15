-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-09-15 20:14:57 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



DROP TABLE AFP CASCADE CONSTRAINTS 
;

DROP TABLE ATENCION_MEDICA CASCADE CONSTRAINTS 
;

DROP TABLE COMUNA CASCADE CONSTRAINTS 
;

DROP TABLE CONDICION_EXAMEN CASCADE CONSTRAINTS 
;

DROP TABLE ESPECIALIDAD CASCADE CONSTRAINTS 
;

DROP TABLE ESTUDIANTE CASCADE CONSTRAINTS 
;

DROP TABLE EXAMEN_SOLICITADO CASCADE CONSTRAINTS 
;

DROP TABLE EXTERNO CASCADE CONSTRAINTS 
;

DROP TABLE FUNCIONARIO CASCADE CONSTRAINTS 
;

DROP TABLE INSTITUCION_SALUD CASCADE CONSTRAINTS 
;

DROP TABLE MEDICO CASCADE CONSTRAINTS 
;

DROP TABLE PACIENTE CASCADE CONSTRAINTS 
;

DROP TABLE PAGO_ATENCION CASCADE CONSTRAINTS 
;

DROP TABLE REGION CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_PAGO CASCADE CONSTRAINTS 
;

DROP TABLE UNIDAD_MEDICA CASCADE CONSTRAINTS 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE AFP 
    ( 
     id_afp     NUMBER (4)  NOT NULL , 
     codigo_afp NUMBER (4)  NOT NULL , 
     nombre_afp VARCHAR2 (10)  NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT PK_AFP PRIMARY KEY ( id_afp ) ;

CREATE TABLE ATENCION_MEDICA 
    ( 
     id_atencion          NUMBER (4)  NOT NULL , 
     fecha_atencion       DATE  NOT NULL , 
     hora_atencion        DATE  NOT NULL , 
     PACIENTE_id_paciente NUMBER (4)  NOT NULL , 
     diagnostico          VARCHAR2 (200)  NOT NULL , 
     MEDICO_id_medico     NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT PK_ATEN_MEDIC PRIMARY KEY ( id_atencion ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER (4)  NOT NULL , 
     nombre_comuna    VARCHAR2 (20)  NOT NULL , 
     REGION_id_region NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT PK_COMUNA PRIMARY KEY ( id_comuna ) ;

CREATE TABLE CONDICION_EXAMEN 
    ( 
     id_condicion                NUMBER (4)  NOT NULL , 
     descripcion_condicion       VARCHAR2 (100)  NOT NULL , 
     EXAMEN_SOLICITADO_id_examen NUMBER (4) 
    ) 
;

ALTER TABLE CONDICION_EXAMEN 
    ADD CONSTRAINT PK_CONDICION_EXA PRIMARY KEY ( id_condicion ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_esp     NUMBER (4)  NOT NULL , 
     nombre_esp VARCHAR2 (40)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT PK_ESP PRIMARY KEY ( id_esp ) ;

CREATE TABLE ESTUDIANTE 
    ( 
     id_paciente NUMBER (4)  NOT NULL , 
     matricula   VARCHAR2 (20)  NOT NULL , 
     carrera     VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE ESTUDIANTE 
    ADD CONSTRAINT PK_ESTUDIANTE PRIMARY KEY ( id_paciente ) ;

CREATE TABLE EXAMEN_SOLICITADO 
    ( 
     id_examen                   NUMBER (4)  NOT NULL , 
     codigo_examen               NUMBER (4)  NOT NULL , 
     nombre_examen               VARCHAR2 (10)  NOT NULL , 
     tipo_muestra                VARCHAR2 (20)  NOT NULL , 
     condiciones_preparacion     VARCHAR2 (20)  NOT NULL , 
     ATENCION_MEDICA_id_atencion NUMBER (4) 
    ) 
;

ALTER TABLE EXAMEN_SOLICITADO 
    ADD CONSTRAINT PK_EXA_SOLI PRIMARY KEY ( id_examen ) ;

CREATE TABLE EXTERNO 
    ( 
     id_paciente              NUMBER (4)  NOT NULL , 
     relacion_con_universidad VARCHAR2 (20)  NOT NULL , 
     ocupacion                VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE EXTERNO 
    ADD CONSTRAINT PK_EXTERNO PRIMARY KEY ( id_paciente ) ;

CREATE TABLE FUNCIONARIO 
    ( 
     id_paciente  NUMBER (4)  NOT NULL , 
     departamento VARCHAR2 (20)  NOT NULL , 
     cargo        VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT PK_FUNCIONARIO PRIMARY KEY ( id_paciente ) ;

CREATE TABLE INSTITUCION_SALUD 
    ( 
     id_inst     NUMBER (4)  NOT NULL , 
     codigo_inst NUMBER (4)  NOT NULL , 
     nombre_inst VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE INSTITUCION_SALUD 
    ADD CONSTRAINT PK_INST_SALUD PRIMARY KEY ( id_inst ) ;

CREATE TABLE MEDICO 
    ( 
     id_medico                   NUMBER (4)  NOT NULL , 
     rut_medico                  VARCHAR2 (20)  NOT NULL , 
     nombre_medico               VARCHAR2 (30)  NOT NULL , 
     fecha_ingreso               DATE  NOT NULL , 
     ESPECIALIDAD_id_esp         NUMBER (4)  NOT NULL , 
     MEDICO_id_medico            NUMBER (4) , 
     AFP_id_afp                  NUMBER (4) , 
     INSTITUCION_SALUD_id_inst   NUMBER (4)  NOT NULL , 
     UNIDAD_MEDICA_id_unidad     NUMBER (4)  NOT NULL , 
     ATENCION_MEDICA_id_atencion NUMBER (4)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX MEDICO__IDX ON MEDICO 
    ( 
     INSTITUCION_SALUD_id_inst ASC 
    ) 
;
CREATE UNIQUE INDEX MEDICO__IDXv1 ON MEDICO 
    ( 
     ATENCION_MEDICA_id_atencion ASC 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT PK_MEDICO PRIMARY KEY ( id_medico ) ;

CREATE TABLE PACIENTE 
    ( 
     id_paciente      NUMBER (4)  NOT NULL , 
     rut_paciente     VARCHAR2 (20)  NOT NULL , 
     nombre_completo  VARCHAR2 (20)  NOT NULL , 
     fecha_nacimiento DATE  NOT NULL , 
     direccion        VARCHAR2 (100)  NOT NULL , 
     sexo             VARCHAR2 (10)  NOT NULL , 
     COMUNA_id_comuna NUMBER (4)  NOT NULL , 
     tipo_usuario     VARCHAR2 (10)  NOT NULL , 
     numero_celular   NUMBER (11)  NOT NULL , 
     email            VARCHAR2 (20) 
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PK_PACIENTE PRIMARY KEY ( id_paciente ) ;

CREATE TABLE PAGO_ATENCION 
    ( 
     id_pago                     NUMBER (4)  NOT NULL , 
     fecha_pago                  DATE  NOT NULL , 
     monto                       NUMBER (8)  NOT NULL , 
     ATENCION_MEDICA_id_atencion NUMBER (4)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX PAGO_ATENCION__IDX ON PAGO_ATENCION 
    ( 
     ATENCION_MEDICA_id_atencion ASC 
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PK_PAGO_ATENCION PRIMARY KEY ( id_pago ) ;

CREATE TABLE REGION 
    ( 
     id_region     NUMBER (4)  NOT NULL , 
     nombre_region VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT PK_REGION PRIMARY KEY ( id_region ) ;

CREATE TABLE TIPO_PAGO 
    ( 
     id_tipo_pago          NUMBER (4)  NOT NULL , 
     descripcion_tipo_pago VARCHAR2 (20)  NOT NULL , 
     PAGO_ATENCION_id_pago NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_PAGO 
    ADD CONSTRAINT PK_TIPO_PAGO PRIMARY KEY ( id_tipo_pago ) ;

CREATE TABLE UNIDAD_MEDICA 
    ( 
     id_unidad     NUMBER (4)  NOT NULL , 
     nombre_unidad VARCHAR2 (20)  NOT NULL , 
     equipamiento  VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE UNIDAD_MEDICA 
    ADD CONSTRAINT PK_UNI_MEDIC PRIMARY KEY ( id_unidad ) ;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT FK_ATEN_MEDIC_MEDIC FOREIGN KEY 
    ( 
     MEDICO_id_medico
    ) 
    REFERENCES MEDICO 
    ( 
     id_medico
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT FK_ATEN_MEDIC_PACI FOREIGN KEY 
    ( 
     PACIENTE_id_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     id_paciente
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT FK_COMUNA_REGION FOREIGN KEY 
    ( 
     REGION_id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE CONDICION_EXAMEN 
    ADD CONSTRAINT FK_CONDI_EXA_EXA_SOLI FOREIGN KEY 
    ( 
     EXAMEN_SOLICITADO_id_examen
    ) 
    REFERENCES EXAMEN_SOLICITADO 
    ( 
     id_examen
    ) 
;

ALTER TABLE ESTUDIANTE 
    ADD CONSTRAINT FK_ESTU_PACI FOREIGN KEY 
    ( 
     id_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     id_paciente
    ) 
;

ALTER TABLE EXAMEN_SOLICITADO 
    ADD CONSTRAINT FK_EXA_SOLI_ATEN_MEDIC FOREIGN KEY 
    ( 
     ATENCION_MEDICA_id_atencion
    ) 
    REFERENCES ATENCION_MEDICA 
    ( 
     id_atencion
    ) 
;

ALTER TABLE EXTERNO 
    ADD CONSTRAINT FK_EXTERNO_PACIENTE FOREIGN KEY 
    ( 
     id_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     id_paciente
    ) 
;

ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT FK_FUNCIONARIO_PACIENTE FOREIGN KEY 
    ( 
     id_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     id_paciente
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT FK_MEDIC_AFP FOREIGN KEY 
    ( 
     AFP_id_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT FK_MEDIC_UNI_MEDIC FOREIGN KEY 
    ( 
     UNIDAD_MEDICA_id_unidad
    ) 
    REFERENCES UNIDAD_MEDICA 
    ( 
     id_unidad
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT FK_MEDICO_ATEN_MEDIC FOREIGN KEY 
    ( 
     ATENCION_MEDICA_id_atencion
    ) 
    REFERENCES ATENCION_MEDICA 
    ( 
     id_atencion
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT FK_MEDICO_ESPECIALIDAD FOREIGN KEY 
    ( 
     ESPECIALIDAD_id_esp
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_esp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT FK_MEDICO_INST_SALUD FOREIGN KEY 
    ( 
     INSTITUCION_SALUD_id_inst
    ) 
    REFERENCES INSTITUCION_SALUD 
    ( 
     id_inst
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT FK_MEDICO_MEDICO FOREIGN KEY 
    ( 
     MEDICO_id_medico
    ) 
    REFERENCES MEDICO 
    ( 
     id_medico
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT FK_PACI_COMUNA FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT FK_PAGO_ATEN_ATEN_MEDIC FOREIGN KEY 
    ( 
     ATENCION_MEDICA_id_atencion
    ) 
    REFERENCES ATENCION_MEDICA 
    ( 
     id_atencion
    ) 
;

ALTER TABLE TIPO_PAGO 
    ADD CONSTRAINT FK_TIPO_PAGO_PAGO_ATENCION FOREIGN KEY 
    ( 
     PAGO_ATENCION_id_pago
    ) 
    REFERENCES PAGO_ATENCION 
    ( 
     id_pago
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            16
-- CREATE INDEX                             3
-- ALTER TABLE                             33
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
