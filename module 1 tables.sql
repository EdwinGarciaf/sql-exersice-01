/*Crear tablas*/
create table toys (
  toy_name varchar2(100),
  weight   number
);
/* Visualiza tablas */
select table_name, iot_name, iot_type, external, 
       partitioned, temporary, cluster_name
from   user_tables;


/* Crear tabla llamada "bricks"*/
create table bricks (
    Colour_name VARCHAR2(10),
    Shape_name VARCHAR2(10)
);

/* Visualizar tabla "bricks" */
SELECT table_name
FROM user_tables
WHERE table_name ='BRICKS';

/* Organización de tablas */

create table toys_heap (
  toy_name varchar2(100)
) organization heap;

select table_name, iot_name, iot_type, external,
       partitioned, temporary, cluster_name
from   user_tables
where  table_name = 'TOYS_HEAP';

/* Tablas organizadas por índices */

create table toys_iot (
  toy_id   integer primary key,
  toy_name varchar2(100)
) organization index;

select table_name, iot_type
from   user_tables
where  table_name = 'TOYS_IOT';

/* Ejercicio "6 Try it!" */

create table bricks_iot (
  bricks_id integer primary key,
  bricks_name VARCHAR2(100)
) organization index;

select table_name, iot_type
from   user_tables
where  table_name = 'BRICKS_IOT';

/* Tablas externas */

create or replace directory toy_dir as '/path/to/file';

create table toys_ext (
  toy_name varchar2(100)
) organization external (
  default directory tmp
  location ('toys.csv')
);

/* Tablas Temporales */

/* Tablas temporales Globales */
create global temporary table toys_gtt (
  toy_name varchar2(100)
);

/* Mesas Temporales privadas */
create private temporary table ora$ptt_toys (
  toy_name varchar2(100)
);

/* Visualización de detalles de tablas temporales */
select table_name, temporary
from   user_tables
where  table_name in ( 'TOYS_GTT', 'ORA$PTT_TOYS' );

/* Tablas de particionamiendo */

create table toys_range (
  toy_name varchar2(100)
) partition by range ( toy_name ) (
  partition p0 values less than ('b'),
  partition p1 values less than ('c')
);

create table toys_list (
  toy_name varchar2(100)
) partition by list ( toy_name ) (
  partition p0 values ('Sir Stripypants'),
  partition p1 values ('Miss Snuggles')
);

create table toys_hash (
  toy_name varchar2(100)
) partition by hash ( toy_name ) partitions 4;

/* Particionamiento combinado */

create table toys_part_iot (
  toy_id integer primary key,
  toy_name varchar2(100)
) organization index
partition by hash ( toy_id ) partitions 4;

/* Visualizar tablas particionadas */

select table_name, partitioned
from   user_tables
where  table_name in ( 'TOYS_HASH', 'TOYS_LIST', 'TOYS_RANGE', 'TOYS_PART_IOT' );

select table_name, partition_name
from   user_tab_partitions;

/* Ejercicio "10 Try it!" */

create table bricks_hash (
  brick_id integer
) partition by HASH (brick_id) PARTITIONS 8;

select table_name, partitioned
from   user_tables
where  table_name = 'BRICKS_HASH';

/* Grupo de tablas */

/* Cluster de tablas */

create cluster toy_cluster (
  toy_name varchar2(100)
);

create table toys_cluster_tab (
  toy_name varchar2(100)
) cluster toy_cluster ( toy_name );

create table toy_owners_cluster_tab (
  owner varchar2(20),
  toy_name varchar2(100)
) cluster toy_cluster ( toy_name );

select cluster_name from user_clusters;

select table_name, cluster_name
from   user_tables
where  table_name in ( 'TOYS_CLUSTER_TAB', 'TOY_OWNERS_CLUSTER_TAB' );

/* Eliminación de Tablas */

select table_name
from   user_tables
where  table_name = 'TOYS_HEAP';

drop table toys_heap;

select table_name
from   user_tables
where  table_name = 'TOYS_HEAP';

/* Ejercicio "13 Try it!" */

create table toys (
  toy_name varchar2(100),
  weight   number
);

drop table toys;

select table_name
from   user_tables
where  table_name = 'TOYS';


