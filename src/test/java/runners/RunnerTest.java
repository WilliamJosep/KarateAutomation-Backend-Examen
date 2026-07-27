package runners;

import com.intuit.karate.junit5.Karate;

public class RunnerTest {

    @Karate.Test
    Karate testUsuarios() {
        return Karate.run(
                "classpath:features/usuarios/getUsuarios.feature",
                "classpath:features/usuarios/postUsuario.feature",
                "classpath:features/usuarios/getUsuarioById.feature",
                "classpath:features/usuarios/putUsuario.feature",
                "classpath:features/usuarios/deleteUsuario.feature",
                "classpath:features/usuarios/usuariosNegativos.feature"
        );
    }
}