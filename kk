<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz Interativo - Juscelino Kubitschek</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .quiz-container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .progress-bar {
            background: rgba(255,255,255,0.2);
            height: 8px;
            border-radius: 4px;
            margin: 20px 0;
            overflow: hidden;
        }
        
        .progress-fill {
            height: 100%;
            background: #4CAF50;
            border-radius: 4px;
            transition: width 0.3s ease;
        }
        
        .question-container {
            padding: 30px;
        }
        
        .question-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 12px;
            margin-bottom: 20px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .options-grid {
            display: grid;
            gap: 12px;
            margin: 25px 0;
        }
        
        .option-btn {
            padding: 16px;
            border: 2px solid #e5e7eb;
            border-radius: 10px;
            background: white;
            cursor: pointer;
            text-align: left;
            font-size: 14px;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
        }
        
        .option-btn:hover {
            border-color: #667eea;
            background: #f8f9ff;
        }
        
        .option-btn.correct {
            background: #d1fae5;
            border-color: #10b981;
            color: #065f46;
        }
        
        .option-btn.incorrect {
            background: #fee2e2;
            border-color: #ef4444;
            color: #991b1b;
        }
        
        .option-number {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #667eea;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 12px;
            font-weight: 600;
        }
        
        .explanation {
            background: #f0f9ff;
            padding: 20px;
            border-radius: 12px;
            margin: 20px 0;
            border-left: 4px solid #0ea5e9;
        }
        
        .next-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            display: block;
            margin: 0 auto;
        }
        
        .next-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
        }
        
        .score-container {
            text-align: center;
            padding: 40px;
        }
        
        .score-circle {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            font-size: 36px;
            font-weight: bold;
            color: white;
            box-shadow: 0 8px 25px rgba(76, 175, 80, 0.25);
        }
        
        .restart-btn {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            margin-top: 20px;
        }
        
        .restart-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(239, 68, 68, 0.3);
        }
        
        .timer {
            background: rgba(255,255,255,0.9);
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            position: absolute;
            top: 20px;
            right: 20px;
        }
    </style>
</head>
<body>
    <div class="quiz-container">
        <div class="header">
            <h1 class="text-3xl font-bold mb-2">Quiz JK</h1>
            <p class="text-base">Teste seus conhecimentos sobre Juscelino Kubitschek</p>
            <div class="progress-bar">
                <div class="progress-fill" id="progress"></div>
            </div>
        </div>
        
        <div class="question-container" id="question-container">
            <div class="timer" id="timer">
                <span id="time">00:00</span>
            </div>
            
            <img id="question-image" class="question-image" src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/b36cd8e1-b853-4cf3-b069-c366c1d523c4.png" alt="Imagem ilustrativa sobre Juscelino Kubitschek">
            
            <h2 class="text-xl font-semibold mb-3" id="question-text"></h2>
            
            <div class="options-grid" id="options-container"></div>
            
            <div class="explanation" id="explanation" style="display: none;">
                <h3 class="text-lg font-semibold mb-2">📚 Explicação:</h3>
                <p id="explanation-text"></p>
            </div>
            
            <button class="next-btn" id="next-btn" style="display: none;">Próxima Pergunta</button>
        </div>
        
        <div class="score-container" id="score-container" style="display: none;">
            <div class="score-circle" id="score-display"></div>
            <h2 class="text-2xl font-bold mb-3">Quiz Concluído!</h2>
            <p class="text-lg mb-4" id="score-message"></p>
            <button class="restart-btn" id="restart-btn">Jogar Novamente</button>
        </div>
    </div>

    <script>
        const questions = [
            {
                question: "Quem foi Juscelino Kubitschek?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/b2af4797-ef53-45b5-b5ac-ba8bb6ecde04.png",
                options: [
                    "Presidente do Brasil entre 1956 e 1961",
                    "Famoso jogador de futebol",
                    "Cantor popular brasileiro",
                    "Explorador do século XIX"
                ],
                answer: 0,
                explanation: "Juscelino Kubitschek foi presidente do Brasil entre 1956 e 1961, conhecido por seu plano de metas e a construção de Brasília."
            },
            {
                question: "Qual foi o principal projeto de Juscelino Kubitschek?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/a8e72f29-e5aa-4ce8-8429-843a2c453d2f.png",
                options: [
                    "Construção da Usina de Itaipu",
                    "Plano de Metas e construção de Brasília",
                    "Reforma agrária",
                    "Criação do Real"
                ],
                answer: 1,
                explanation: "O principal projeto de JK foi o Plano de Metas, que incluía a construção da nova capital Brasília, inaugurada em 1960."
            },
            {
                question: "Em que ano Brasília foi inaugurada?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/726dd6bf-7bdd-41c3-9125-19fc795c058c.png",
                options: ["1960", "1950", "1970", "1940"],
                answer: 0,
                explanation: "Brasília foi inaugurada em 21 de abril de 1960, transformando-se na nova capital do Brasil durante o governo de JK."
            },
            {
                question: "Qual era o slogan do governo de Juscelino Kubitschek?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/b099b124-bd9e-40ed-a921-a910243600f0.png",
                options: [
                    "50 anos em 5",
                    "Brasil acima de tudo",
                    "Ordem e Progresso",
                    "Paz e Amor"
                ],
                answer: 0,
                explanation: "O slogan '50 anos em 5' representava a ambição de realizar em cinco anos o desenvolvimento equivalente a 50 anos."
            },
            {
                question: "Qual era a profissão de Juscelino Kubitschek antes de ser presidente?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/a14a4a49-1d4c-403c-b067-b6143d9e895d.png",
                options: ["Médico", "Engenheiro", "Advogado", "Professor"],
                answer: 0,
                explanation: "JK era médico formado pela Universidade Federal de Minas Gerais antes de ingressar na carreira política."
            },
            {
                question: "Qual foi o impacto econômico do governo JK?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/24449102-2aa3-4ef2-8f69-115d9c217e00.png",
                options: [
                    "Estagnação econômica",
                    "Grande crescimento industrial e infraestrutura",
                    "Crise financeira",
                    "Nenhum impacto"
                ],
                answer: 1,
                explanation: "O governo JK promoveu grande crescimento industrial e desenvolvimento da infraestrutura, com significativos investimentos em energia, transportes e indústria."
            },
            {
                question: "Qual cidade JK escolheu para ser a nova capital do Brasil?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/93d08aa6-b00e-4d99-bda9-33d8bd165580.png",
                options: ["Rio de Janeiro", "São Paulo", "Brasília", "Belo Horizonte"],
                answer: 2,
                explanation: "Brasília foi escolhida como a nova capital federal, localizada no planalto central brasileiro, seguindo determinação constitucional."
            },
            {
                question: "Qual era o nome do plano econômico de JK?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/c737c413-8fb9-40d4-ade5-8336316df193.png",
                options: [
                    "Plano Real",
                    "Plano de Metas",
                    "Plano Cruzado",
                    "Plano Collor"
                ],
                answer: 1,
                explanation: "O Plano de Metas foi o programa de governo que orientou as ações desenvolvimentistas do governo JK em 31 setores da economia."
            },
            {
                question: "Qual foi a principal característica do governo JK?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/cc130485-aa37-4022-be19-7908305bd6e9.png",
                options: [
                    "Conservadorismo",
                    "Desenvolvimentismo e modernização",
                    "Isolacionismo",
                    "Populismo radical"
                ],
                answer: 1,
                explanation: "O governo JK foi marcado pelo desenvolvimentismo e modernização do Brasil, com forte ênfase no crescimento econômico e industrial."
            },
            {
                question: "Qual foi o legado mais duradouro de Juscelino Kubitschek?",
                image: "https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/64a0700b-2a86-484b-8910-deb1f598cf1e.png",
                options: [
                    "A construção de Brasília",
                    "A criação do SUS",
                    "A independência do Brasil",
                    "A abolição da escravatura"
                ],
                answer: 0,
                explanation: "Brasília, declarada Patrimônio Mundial da Humanidade pela UNESCO, é considerado o maior legado do governo JK."
            }
        ];

        // Variáveis globais
        let currentQuestion = 0;
        let score = 0;
        let timeElapsed = 0;
        let timerInterval;
        let gameStarted = false;

        // Elementos DOM
        const questionImage = document.getElementById('question-image');
        const questionText = document.getElementById('question-text');
        const optionsContainer = document.getElementById('options-container');
        const explanation = document.getElementById('explanation');
        const explanationText = document.getElementById('explanation-text');
        const nextBtn = document.getElementById('next-btn');
        const progressBar = document.getElementById('progress');
        const questionContainer = document.getElementById('question-container');
        const scoreContainer = document.getElementById('score-container');
        const scoreDisplay = document.getElementById('score-display');
        const scoreMessage = document.getElementById('score-message');
        const restartBtn = document.getElementById('restart-btn');
        const timer = document.getElementById('time');

        // Função para iniciar o timer
        function startTimer() {
            if (!gameStarted) {
                gameStarted = true;
                timerInterval = setInterval(() => {
                    timeElapsed++;
                    const minutes = Math.floor(timeElapsed / 60);
                    const seconds = timeElapsed % 60;
                    timer.textContent = `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
                }, 1000);
            }
        }

        // Função para carregar a pergunta atual
        function loadQuestion() {
            startTimer();
            const question = questions[currentQuestion];
            
            questionImage.src = question.image;
            questionImage.alt = `Imagem ilustrativa sobre: ${question.question}`;
            questionText.textContent = question.question;
            
            optionsContainer.innerHTML = '';
            question.options.forEach((option, index) => {
                const button = document.createElement('button');
                button.className = 'option-btn';
                button.innerHTML = `
                    <div class="option-number">${index + 1}</div>
                    ${option}
                `;
                button.addEventListener('click', () => checkAnswer(index));
                optionsContainer.appendChild(button);
            });
            
            explanation.style.display = 'none';
            nextBtn.style.display = 'none';
            
            progressBar.style.width = `${((currentQuestion + 1) / questions.length) * 100}%`;
        }

        // Função para verificar a resposta
        function checkAnswer(selectedIndex) {
            clearInterval(timerInterval);
            const question = questions[currentQuestion];
            const options = document.querySelectorAll('.option-btn');
            
            options.forEach((option, index) => {
                if (index === question.answer) {
                    option.classList.add('correct');
                } else if (index === selectedIndex && index !== question.answer) {
                    option.classList.add('incorrect');
                }
                option.style.pointerEvents = 'none';
            });
            
            if (selectedIndex === question.answer) {
                score++;
            }
            
            explanationText.textContent = question.explanation;
            explanation.style.display = 'block';
            nextBtn.style.display = 'block';
        }

        // Função para mostrar a pontuação final
        function showScore() {
            clearInterval(timerInterval);
            questionContainer.style.display = 'none';
            scoreContainer.style.display = 'block';
            
            scoreDisplay.textContent = `${score}/${questions.length}`;
            
            const percentage = (score / questions.length) * 100;
            let message;
            
            if (percentage >= 80) {
                message = "Excelente! Você é um expert em JK!";
            } else if (percentage >= 60) {
                message = "Muito bom! Você conhece bem a história de JK!";
            } else if (percentage >= 40) {
                message = "Bom! Mais alguns estudos e você será um expert!";
            } else {
                message = "Continue estudando! A história de JK é fascinante!";
            }
            
            scoreMessage.textContent = message;
        }

        // Event listeners
        nextBtn.addEventListener('click', () => {
            currentQuestion++;
            if (currentQuestion < questions.length) {
                loadQuestion();
            } else {
                showScore();
            }
        });

        restartBtn.addEventListener('click', () => {
            currentQuestion = 0;
            score = 0;
            timeElapsed = 0;
            gameStarted = false;
            questionContainer.style.display = 'block';
            scoreContainer.style.display = 'none';
            timer.textContent = '00:00';
            loadQuestion();
        });

        // Iniciar o quiz
        loadQuestion();
    </script>
</body>
</html>

