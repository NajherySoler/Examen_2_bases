CREATE OR REPLACE PROCEDURE sp_agendar_cirugia (
    p_id_cirugia         IN INT,
    p_id_mascota         IN INT,
    p_cedula_veterinario IN VARCHAR2,
    p_id_quirofano       IN INT,
    p_fecha              IN DATE,
    p_hora_inicio        IN VARCHAR2,
    p_hora_fin           IN VARCHAR2
)
IS
    v_conflictos NUMBER := 0;
BEGIN

    SAVEPOINT inicio_transaccion;

    SELECT COUNT(*)
    INTO v_conflictos
    FROM PROGRAMACION_CIRUGIA
    WHERE id_quirofano = p_id_quirofano
      AND fecha = p_fecha
      AND (
            (p_hora_inicio < hora_fin)   
        AND (p_hora_fin > hora_inicio)   
          );

    --ROLLBACK + ERROR
  
    IF v_conflictos > 0 THEN
        ROLLBACK TO inicio_transaccion;
        RAISE_APPLICATION_ERROR(
            -20001,
            'No se puede agendar la cirugía: el quirófano ya está ocupado en ese horario.'
        );
    END IF;

    INSERT INTO PROGRAMACION_CIRUGIA (
        id_cirugia,
        id_mascota,
        cedula_veterinario,
        id_quirofano,
        fecha,
        hora_inicio,
        hora_fin
    ) VALUES (
        p_id_cirugia,
        p_id_mascota,
        p_cedula_veterinario,
        p_id_quirofano,
        p_fecha,
        p_hora_inicio,
        p_hora_fin
    );
    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO inicio_transaccion;
        RAISE;
END sp_agendar_cirugia;
/
