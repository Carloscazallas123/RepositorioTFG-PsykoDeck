package frameprincipal;

import java.awt.Color;
import java.awt.Dimension;
import java.awt.EventQueue;
import java.awt.Image;

import javax.swing.ImageIcon;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JPanel;

public class FramePrincipal extends JFrame {

	private static final long serialVersionUID = 1L;

	private static final int ANCHO_CONTENIDO = 1280;
	private static final int ALTO_CONTENIDO = 720;

	private static final int ANCHO_CARTA_JUEGO = 100;
	private static final int ALTO_CARTA_JUEGO = 140;
	private static final int ANCHO_CARTA_WIKI = 250;
	private static final int ALTO_CARTA_WIKI = 350;
	private static final int NUM_CARTAS_MANO = 6;

	private JPanel contentPane;

	/**
	 * Launch the application.
	 */
	public static void main(String[] args) {
		EventQueue.invokeLater(new Runnable() {
			public void run() {
				try {
					FramePrincipal frame = new FramePrincipal();
					frame.setVisible(true);
				} catch (Exception e) {
					e.printStackTrace();
				}
			}
		});
	}

	/**
	 * Create the frame.
	 */
	public FramePrincipal() {
		setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
		setResizable(false);

		contentPane = new JPanel();
		contentPane.setLayout(null);
		contentPane.setPreferredSize(new Dimension(ANCHO_CONTENIDO, ALTO_CONTENIDO));
		contentPane.setBackground(Color.WHITE); // para ver el área exacta
		setContentPane(contentPane);

		// La imagen exportada desde Krita ya es 250x350
		ImageIcon iconoOriginal = new ImageIcon("src/imagenes/CartaPrueba.png");
		System.out.println("Carta cargada: "
				+ iconoOriginal.getIconWidth() + "x" + iconoOriginal.getIconHeight());

		// WIKI: se muestra tal cual, a 250x350
		JLabel cartaWiki = new JLabel(iconoOriginal);
		cartaWiki.setBounds(20, 20, ANCHO_CARTA_WIKI, ALTO_CARTA_WIKI);
		contentPane.add(cartaWiki);

		// JUEGO: mano llena = 6 cartas de 100x140 (límite según Mecanicas.md)
		Image imgJuego = iconoOriginal.getImage().getScaledInstance(
				ANCHO_CARTA_JUEGO, ALTO_CARTA_JUEGO, Image.SCALE_SMOOTH);
		ImageIcon iconoJuego = new ImageIcon(imgJuego);

		int separacion = 20;
		int xInicial = (ANCHO_CONTENIDO - (NUM_CARTAS_MANO * ANCHO_CARTA_JUEGO
				+ (NUM_CARTAS_MANO - 1) * separacion)) / 2;

		for (int i = 0; i < NUM_CARTAS_MANO; i++) {
			JLabel carta = new JLabel(iconoJuego);
			carta.setBounds(xInicial + i * (ANCHO_CARTA_JUEGO + separacion),
					ALTO_CONTENIDO - ALTO_CARTA_JUEGO,
					ANCHO_CARTA_JUEGO, ALTO_CARTA_JUEGO);
			contentPane.add(carta);
		}

		pack();
		setLocationRelativeTo(null);
	}

}
