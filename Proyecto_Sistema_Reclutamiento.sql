USE SistemaReclutamiento;
GO

SELECT 
    C.Nombre AS 'Nombre del Candidato',
    V.TituloPuesto AS 'Vacante Solicitada',
    V.Departamento,
    E.FechaEntrevista AS 'Fecha de Cita',
    E.Resultado AS 'Estado del Proceso'
FROM Entrevistas E
INNER JOIN Candidatos C ON E.CandidatoId = C.CandidatoId
INNER JOIN Vacantes V ON E.VacanteId = V.VacanteId;