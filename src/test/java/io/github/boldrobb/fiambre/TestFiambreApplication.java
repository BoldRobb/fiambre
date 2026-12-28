package io.github.boldrobb.fiambre;

import org.springframework.boot.SpringApplication;

public class TestFiambreApplication {

	public static void main(String[] args) {
		SpringApplication.from(FiambreApplication::main).with(TestcontainersConfiguration.class).run(args);
	}

}
