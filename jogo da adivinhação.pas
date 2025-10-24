program Adivinhe_o_numero;
uses crt;
var RESP, NUMERO, CONT: integer;
    CORR, PERG: String;
begin
// número aleatório
 Randomize();
 NUMERO := Random(100);
 
// jogo
 PERG := 'sim';
 CONT := 1;
 while (PERG = 'sim')  do
 begin
  writeln('Adivinhe o número (entre 1 e 100)');
  readln(RESP);
  clrscr;
  
  if (RESP = NUMERO) then
  begin
   PERG := 'não';
   NUMERO := Random(100);
  end
  
  else
   if (NUMERO > RESP) then
   begin
    writeln('Número errado, tente novamente. Dica: o número é maior.');
    CONT := CONT + 1;
   end
   
  else 
   if (NUMERO < RESP) then
   begin
    writeln('Número errado, tente novamente. Dica: o número é menor.');
    CONT := CONT + 1;
   end;
 
// tomada de decisão em relação ao número
  if (PERG = 'não') then
  begin
   if (CONT = 1) then
   begin
    writeln('Você acertou o número; ele é ', RESP, ' e demorou ', CONT, ' tentativas.');
    writeln('Uau, de primeira!');
    writeln('Você deseja continuar? (sim/não)');
    readln(PERG);
    CONT := 1;
    clrscr;
   end
   
  else
   if (CONT = 2) or (CONT = 3) then
   begin
     writeln('Você acertou o número; ele é ', RESP, ' e demorou ', CONT, ' tentativas.');
     writeln('É como dizem: aprendendo com os erros!');
     writeln('Você deseja continuar? (sim/não)');
     readln(PERG);
     CONT := 1;
     clrscr;
   end
    
  else
   if (CONT >= 4) then
   begin
    writeln('Você acertou o número; ele é ', RESP, ' e demorou ', CONT, ' tentativas.');
     writeln('Você vai conseguir de primeira na próxima!');
     writeln('Você deseja continuar? (sim/não)');
     readln(PERG);
     CONT := 1;
     clrscr;
   end;
  end;
 end;
end.