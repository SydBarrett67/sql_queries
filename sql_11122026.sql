-- 01
select  C.descrizione, C.data, C.ora_inizio, I.nome, S.nome
from    corso C, istruttore I, sala S
where   C.id_istr   = I.id_istr
and     C.id_sala   = S.id_sala
order by C.data, C.ora_inizio

-- 02
select  C.data, C.prezzo, C.titolo
from    corso C, socio S, prenotazione P
where   P.id_socio  = S.id_socio
and     P.id_corso  = C.id_corso
and     S.nome      = "Giulia"
and     S.cognome   = "Neri"

-- 03
select  C.titolo, count(P.id_corso)
from    corso C, prenotazione P
where   P.id_corso  = P.id_corso
and     P.stato     = "Confermata"
group by C.titolo
