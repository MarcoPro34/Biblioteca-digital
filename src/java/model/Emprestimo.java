//Autores:
//Milene Miuki Kawamura RGM11241202512
//Marco Gregório Santos Camargo RGM11231103560
//Samuel Henrique Barbosa Pereira RGM11241103594

package model;

import java.util.Date;

public class Emprestimo {
    private int idEmprestimo;
    private int idLeitor;
    private String isbnLivro;
    private Date dataEmprestimo;
    private Date dataDevolucaoPrevista;
    private Date dataDevolucaoReal; // Null se ainda não devolvido

    // Construtor (opcional)

    // Getters
    public int getIdEmprestimo() { return idEmprestimo; }
    public int getIdLeitor() { return idLeitor; }
    public String getIsbnLivro() { return isbnLivro; }
    public Date getDataEmprestimo() { return dataEmprestimo; }
    public Date getDataDevolucaoPrevista() { return dataDevolucaoPrevista; }
    public Date getDataDevolucaoReal() { return dataDevolucaoReal; }

    // Setters
    public void setIdEmprestimo(int idEmprestimo) { this.idEmprestimo = idEmprestimo; }
    public void setIdLeitor(int idLeitor) { this.idLeitor = idLeitor; }
    public void setIsbnLivro(String isbnLivro) { this.isbnLivro = isbnLivro; }
    public void setDataEmprestimo(Date dataEmprestimo) { this.dataEmprestimo = dataEmprestimo; }
    public void setDataDevolucaoPrevista(Date dataDevolucaoPrevista) { this.dataDevolucaoPrevista = dataDevolucaoPrevista; }
    public void setDataDevolucaoReal(Date dataDevolucaoReal) { this.dataDevolucaoReal = dataDevolucaoReal; }
}