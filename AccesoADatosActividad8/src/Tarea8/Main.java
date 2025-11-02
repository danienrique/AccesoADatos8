package Tarea8;

import java.io.File;
import java.io.FileOutputStream;
import javax.xml.transform.*;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;



public class Main {
	public static void main(String[] args) {
		String hojaEstilo = "Alumnos.xsl", datosAlumnos = "Alumnos.xml";
		File pagina = new File("paginaAlumnos.html");
		
		try(FileOutputStream os = new FileOutputStream(pagina)){
			Source estilo = new StreamSource(hojaEstilo);
			Source datos = new StreamSource(datosAlumnos);
			
			Result resultado = new StreamResult(os);
			
			Transformer transformador = TransformerFactory.newInstance().newTransformer(estilo);
			transformador.transform(datos, resultado);
			
		} catch(Exception e) {
			System.out.println("Error: " + e.getMessage());
		}
	}
}
