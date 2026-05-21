//
//  ViewController.swift
//  IMCCalculadora
//

import UIKit

class ViewController: UIViewController {

    // MARK: - UI

    let tituloLabel = UILabel()

    // Altura
    let alturaTituloLabel = UILabel()
    let alturaValorLabel = UILabel()
    let alturaSlider = UISlider()

    // Peso
    let pesoTituloLabel = UILabel()
    let pesoValorLabel = UILabel()
    let pesoStepper = UIStepper()

    // Resultado
    let resultadoLabel = UILabel()
    let categoriaLabel = UILabel()
    let descripcionLabel = UILabel()

    // MARK: - Valores

    var alturaCM: Float = 170
    var pesoKG: Double = 70

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        configurarVista()
        actualizarUI()
    }

    // MARK: - Configuración

    func configurarVista() {

        view.backgroundColor = .systemBackground

        // Título
        tituloLabel.text = "Calculadora IMC"
        tituloLabel.font = .systemFont(ofSize: 32, weight: .bold)
        tituloLabel.textAlignment = .center

        // ALTURA

        alturaTituloLabel.text = "Altura"
        alturaTituloLabel.font = .systemFont(ofSize: 20, weight: .semibold)

        alturaValorLabel.font = .systemFont(ofSize: 18)
        alturaValorLabel.textColor = .secondaryLabel
        alturaValorLabel.textAlignment = .right

        alturaSlider.minimumValue = 100
        alturaSlider.maximumValue = 220
        alturaSlider.value = alturaCM

        alturaSlider.addTarget(
            self,
            action: #selector(alturaCambiada),
            for: .valueChanged
        )

        // PESO

        pesoTituloLabel.text = "Peso"
        pesoTituloLabel.font = .systemFont(ofSize: 20, weight: .semibold)

        pesoValorLabel.font = .systemFont(ofSize: 18)
        pesoValorLabel.textColor = .secondaryLabel
        pesoValorLabel.textAlignment = .right

        pesoStepper.minimumValue = 30
        pesoStepper.maximumValue = 250
        pesoStepper.stepValue = 1
        pesoStepper.value = pesoKG

        pesoStepper.addTarget(
            self,
            action: #selector(pesoCambiado),
            for: .valueChanged
        )

        // RESULTADO

        resultadoLabel.font = .systemFont(ofSize: 60, weight: .bold)
        resultadoLabel.textAlignment = .center

        categoriaLabel.font = .systemFont(ofSize: 26, weight: .semibold)
        categoriaLabel.textAlignment = .center

        descripcionLabel.font = .systemFont(ofSize: 16)
        descripcionLabel.textAlignment = .center
        descripcionLabel.textColor = .secondaryLabel
        descripcionLabel.numberOfLines = 0

        // STACKS

        let alturaHeader = UIStackView(arrangedSubviews: [
            alturaTituloLabel,
            alturaValorLabel
        ])

        alturaHeader.axis = .horizontal
        alturaHeader.distribution = .equalSpacing

        let pesoHeader = UIStackView(arrangedSubviews: [
            pesoTituloLabel,
            pesoValorLabel
        ])

        pesoHeader.axis = .horizontal
        pesoHeader.distribution = .equalSpacing

        let stack = UIStackView(arrangedSubviews: [
            tituloLabel,
            alturaHeader,
            alturaSlider,
            pesoHeader,
            pesoStepper,
            resultadoLabel,
            categoriaLabel,
            descripcionLabel
        ])

        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([

            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),

            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    // MARK: - Actions

    @objc func alturaCambiada() {

        alturaCM = round(alturaSlider.value)
        actualizarUI()
    }

    @objc func pesoCambiado() {

        pesoKG = pesoStepper.value
        actualizarUI()
    }

    // MARK: - IMC

    func actualizarUI() {

        alturaValorLabel.text = "\(Int(alturaCM)) cm"
        pesoValorLabel.text = "\(Int(pesoKG)) kg"

        let alturaM = Double(alturaCM) / 100

        let imc = pesoKG / (alturaM * alturaM)

        resultadoLabel.text = String(format: "%.1f", imc)

        actualizarCategoria(imc)
    }

    func actualizarCategoria(_ imc: Double) {

        if imc < 18.5 {

            categoriaLabel.text = "Bajo peso"
            categoriaLabel.textColor = .systemBlue

            descripcionLabel.text =
            "Tu peso está por debajo del rango saludable."

        } else if imc < 25 {

            categoriaLabel.text = "Peso normal"
            categoriaLabel.textColor = .systemGreen

            descripcionLabel.text =
            "¡Enhorabuena! Tu peso está dentro del rango saludable."

        } else if imc < 30 {

            categoriaLabel.text = "Sobrepeso"
            categoriaLabel.textColor = .systemOrange

            descripcionLabel.text =
            "Tu peso está ligeramente por encima del rango saludable."

        } else {

            categoriaLabel.text = "Obesidad"
            categoriaLabel.textColor = .systemRed

            descripcionLabel.text =
            "Tu peso supera el rango saludable."
        }
    }
}
