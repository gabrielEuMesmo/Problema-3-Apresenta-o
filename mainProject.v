module mainProject(adicionar, aprovado, reprovado, cheia, garrafa, but, CLK,CLK1, S0, S1, S2, S3, descartado, posicao, alarme, alarmeGarrafa, valvula, motor);


	//Modulo Principal do Projeto;
	
	input adicionar, aprovado, reprovado, cheia, garrafa, but, CLK, CLK1;
	output descartado, posicao, alarme, alarmeGarrafa, valvula, motor;
	output [6:0] S0, S1, S2, S3;
	
	edge_detector(CLK, ,butDeb, PulseBut); 
	
	debouncer(garrafa, CLK, TemGDeb);
	
	debouncer(adicionar, CLK, adicionarDeb);
	
	debouncer(aprovado, CLK, aprovadoDeb);

	
	debouncerNeg(but, CLK, butDeb);
	
	debouncerNeg(reset, CLK, resetDeb);
	
	main( ~Start, adicionarDeb, S0, S1, posicao, CLK, TemR);
	
	and(Enable, Start, ~posicao);

	mainContadorDuzias(conta, Start, S2, S3); 
	
	Start_Stop(PulseBut, garrafa, CLK, Start, alarmeGarrafa, resetDeb);
	
	MEFenchimento(CLK, TemR, Enable, garrafa, cheia, motor, pronto, valvula, alarme);
	
	CQ(pronto, aprovadoDeb, reprovado, CLK, conta, descartado, posicao);
	
endmodule
	
	
	