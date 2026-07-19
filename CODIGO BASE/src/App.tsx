/**
 * @license
 * SPDX-License-Identifier: Apache-2.0
 */

import React, { useState, useEffect } from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { 
  FileText, 
  Upload, 
  PlusCircle, 
  LayoutDashboard, 
  BookOpen, 
  Settings, 
  ChevronRight, 
  Search, 
  Bell, 
  User,
  ArrowRight,
  Zap,
  Shield,
  Layers,
  Cpu,
  CheckCircle2,
  AlertCircle,
  Download,
  Share2,
  Sparkles,
  Camera,
  FileUp,
  History,
  X,
  Eye,
  Scissors,
  Info
} from 'lucide-react';
import { MOCK_POPS, POP, AI_SUGGESTIONS } from './lib/mockData';

// --- Components ---

const GlassCard = ({ children, className = "", onClick, ...props }: { children: React.ReactNode, className?: string, onClick?: () => void, [key: string]: any }) => (
  <div 
    onClick={onClick}
    className={`glass glass-hover rounded-2xl p-6 ${className} ${onClick ? 'cursor-pointer' : ''}`}
    {...props}
  >
    {children}
  </div>
);

const Button = ({ children, variant = 'primary', onClick, className = "", disabled = false }: any) => {
  const variants = {
    primary: "bg-blue-600 hover:bg-blue-500 text-white shadow-lg shadow-blue-500/20",
    secondary: "bg-white/10 hover:bg-white/20 text-white border border-white/10",
    outline: "border border-white/20 hover:border-white/40 text-white",
    ghost: "hover:bg-white/5 text-white/70 hover:text-white"
  };
  
  return (
    <button 
      onClick={onClick}
      disabled={disabled}
      className={`px-6 py-2.5 rounded-xl font-medium transition-all duration-200 flex items-center justify-center gap-2 disabled:opacity-50 disabled:cursor-not-allowed ${variants[variant as keyof typeof variants]} ${className}`}
    >
      {children}
    </button>
  );
};

const Tooltip = ({ text, children }: { text: string, children: React.ReactNode }) => {
  const [isVisible, setIsVisible] = useState(false);

  return (
    <div className="relative inline-block group">
      <div 
        onMouseEnter={() => setIsVisible(true)}
        onMouseLeave={() => setIsVisible(false)}
        className="cursor-help"
      >
        {children}
      </div>
      <AnimatePresence>
        {isVisible && (
          <motion.div
            initial={{ opacity: 0, y: 5, scale: 0.95 }}
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={{ opacity: 0, y: 5, scale: 0.95 }}
            className="absolute z-[100] bottom-full left-1/2 -translate-x-1/2 mb-2 w-48 p-2 bg-[#0a0a0a] border border-white/10 rounded-lg shadow-2xl text-[10px] text-white/70 leading-tight text-center pointer-events-none"
          >
            {text}
            <div className="absolute top-full left-1/2 -translate-x-1/2 border-8 border-transparent border-t-[#0a0a0a]" />
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
};

const Sidebar = ({ activePage, onNavigate }: { activePage: string, onNavigate: (page: string) => void }) => (
  <aside className="w-64 border-r border-white/5 flex flex-col p-6">
    <div className="flex items-center gap-2 mb-12 cursor-pointer" onClick={() => onNavigate('landing')}>
      <div className="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center glow-blue">
        <Zap size={18} fill="white" />
      </div>
      <span className="font-display font-bold text-xl tracking-tight">POP AI</span>
    </div>

    <nav className="flex-1 space-y-2">
      <button 
        onClick={() => onNavigate('dashboard')}
        className={`w-full flex items-center gap-3 px-4 py-3 rounded-xl transition-all ${activePage === 'dashboard' ? 'bg-blue-600/10 text-blue-400 font-medium' : 'text-white/50 hover:bg-white/5 hover:text-white'}`}
      >
        <LayoutDashboard size={20} /> Dashboard
      </button>
      <button 
        onClick={() => onNavigate('upload')} 
        className={`w-full flex items-center gap-3 px-4 py-3 rounded-xl transition-all ${activePage === 'upload' ? 'bg-blue-600/10 text-blue-400 font-medium' : 'text-white/50 hover:bg-white/5 hover:text-white'}`}
      >
        <Upload size={20} /> Ler Documento
      </button>
      <button 
        onClick={() => onNavigate('create')} 
        className={`w-full flex items-center gap-3 px-4 py-3 rounded-xl transition-all ${activePage === 'create' ? 'bg-blue-600/10 text-blue-400 font-medium' : 'text-white/50 hover:bg-white/5 hover:text-white'}`}
      >
        <PlusCircle size={20} /> Novo POP
      </button>
      <button 
        onClick={() => onNavigate('library')}
        className={`w-full flex items-center gap-3 px-4 py-3 rounded-xl transition-all ${activePage === 'library' ? 'bg-blue-600/10 text-blue-400 font-medium' : 'text-white/50 hover:bg-white/5 hover:text-white'}`}
      >
        <BookOpen size={20} /> Biblioteca
      </button>
      <button 
        onClick={() => onNavigate('presentation')}
        className={`w-full flex items-center gap-3 px-4 py-3 rounded-xl transition-all ${activePage === 'presentation' ? 'bg-blue-600/10 text-blue-400 font-medium' : 'text-white/50 hover:bg-white/5 hover:text-white'}`}
      >
        <FileText size={20} /> Pitch para o Gestor
      </button>
    </nav>

    <div className="pt-6 border-t border-white/5 space-y-2">
      <button 
        onClick={() => onNavigate('settings')}
        className={`w-full flex items-center gap-3 px-4 py-3 rounded-xl transition-all ${activePage === 'settings' ? 'bg-blue-600/10 text-blue-400 font-medium' : 'text-white/50 hover:bg-white/5 hover:text-white'}`}
      >
        <Settings size={20} /> Configurações
      </button>
      <div className="p-4 glass rounded-xl mt-4">
        <p className="text-[10px] font-bold text-white/30 uppercase tracking-widest mb-2">Plano Grátis</p>
        <div className="h-1 w-full bg-white/10 rounded-full mb-2">
          <div className="h-full w-1/3 bg-blue-500" />
        </div>
        <p className="text-[10px] text-white/50">3 de 10 POPs usados</p>
      </div>
    </div>
  </aside>
);

// --- Sections ---

const LandingPage = ({ onStart }: { onStart: () => void }) => {
  return (
    <div className="min-h-screen bg-[#050505] overflow-hidden">
      {/* Navbar */}
      <nav className="fixed top-0 w-full z-50 glass border-b-0 py-4 px-8 flex justify-between items-center">
        <div className="flex items-center gap-2">
          <div className="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center glow-blue">
            <Zap size={18} fill="white" />
          </div>
          <span className="font-display font-bold text-xl tracking-tight">POP AI</span>
        </div>
        <div className="hidden md:flex items-center gap-8 text-sm font-medium text-white/60">
          <a href="#beneficios" className="hover:text-white transition-colors">Benefícios</a>
          <a href="#como-funciona" className="hover:text-white transition-colors">Como funciona</a>
          <a href="#cenarios" className="hover:text-white transition-colors">Cenários</a>
          <a href="#notebooklm" className="hover:text-white transition-colors">NotebookLM</a>
        </div>
        <Button onClick={onStart}>Entrar no App</Button>
      </nav>

      {/* Hero Section */}
      <section id="hero" className="relative pt-32 pb-20 px-8 max-w-7xl mx-auto flex flex-col items-center text-center">
        {/* Background Glows */}
        <div className="absolute top-[-10%] left-[-10%] w-[40%] h-[40%] bg-blue-600/10 blur-[120px] rounded-full" />
        <div className="absolute bottom-[-10%] right-[-10%] w-[40%] h-[40%] bg-purple-600/10 blur-[120px] rounded-full" />

        <motion.div 
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.8 }}
        >
          <div className="inline-flex items-center gap-2 px-4 py-1.5 rounded-full bg-blue-500/10 border border-blue-500/20 text-blue-400 text-xs font-bold uppercase tracking-widest mb-6">
            <Sparkles size={14} /> Inteligência Operacional
          </div>
          <h1 className="font-display text-5xl md:text-7xl font-bold leading-[1.1] mb-6 tracking-tight">
            Seu procedimento antigo <br />
            <span className="text-transparent bg-clip-text bg-gradient-to-r from-blue-400 to-blue-600">
              pode virar um conhecimento vivo.
            </span>
          </h1>
          <p className="text-white/60 text-lg md:text-xl max-w-2xl mx-auto mb-10 leading-relaxed">
            O POP AI lê seus documentos estáticos, extrai a inteligência e transforma processos esquecidos em uma base de conhecimento dinâmica e pronta para o futuro.
          </p>
          <div className="flex flex-col sm:flex-row gap-4 justify-center">
            <Button onClick={onStart} className="text-lg px-8 py-4">Testar Gratuitamente <ArrowRight size={20} /></Button>
            <Button 
              variant="secondary" 
              className="text-lg px-8 py-4"
              onClick={() => document.getElementById('como-funciona')?.scrollIntoView({ behavior: 'smooth' })}
            >
              Ver como funciona
            </Button>
          </div>
        </motion.div>

        {/* 3D Hero Visual Simulation */}
        <div className="relative mt-20 w-full max-w-5xl aspect-video perspective-1000">
          <motion.div 
            className="relative w-full h-full"
            initial={{ rotateX: 20, opacity: 0 }}
            animate={{ rotateX: 10, opacity: 1 }}
            transition={{ duration: 1.2, delay: 0.2 }}
          >
            {/* Floating Cards */}
            <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-full h-full flex items-center justify-center">
              {/* Main App Preview */}
              <div className="w-[80%] h-[80%] glass rounded-2xl glow-blue overflow-hidden relative z-10">
                <div className="h-8 bg-white/5 border-b border-white/10 flex items-center px-4 gap-2">
                  <div className="w-2 h-2 rounded-full bg-red-500/50" />
                  <div className="w-2 h-2 rounded-full bg-yellow-500/50" />
                  <div className="w-2 h-2 rounded-full bg-green-500/50" />
                </div>
                <div className="p-8 flex gap-6">
                   <div className="w-1/3 space-y-4">
                      <div className="h-4 w-full bg-white/10 rounded" />
                      <div className="h-4 w-2/3 bg-white/10 rounded" />
                      <div className="h-32 w-full bg-white/5 rounded-xl border border-dashed border-white/20 flex items-center justify-center">
                        <Upload size={24} className="text-white/20" />
                      </div>
                   </div>
                   <div className="flex-1 space-y-4">
                      <div className="h-8 w-1/2 bg-blue-500/20 rounded" />
                      <div className="space-y-2">
                        {[1,2,3,4].map(i => (
                          <div key={i} className="h-12 w-full bg-white/5 rounded-lg border border-white/10" />
                        ))}
                      </div>
                   </div>
                </div>
              </div>

              {/* Floating Elements */}
              <motion.div 
                className="absolute -top-10 -right-10 w-64 h-80 glass rounded-xl z-20 p-6 animate-float"
                style={{ animationDelay: '1s' }}
              >
                <div className="flex items-center gap-2 mb-4">
                  <FileText size={16} className="text-blue-400" />
                  <span className="text-xs font-bold uppercase tracking-wider text-white/40">Scanner Ativo</span>
                </div>
                <div className="space-y-3">
                  <div className="h-2 w-full bg-blue-400/30 rounded" />
                  <div className="h-2 w-full bg-blue-400/20 rounded" />
                  <div className="h-2 w-3/4 bg-blue-400/10 rounded" />
                  <div className="pt-4 space-y-2">
                    <div className="flex justify-between text-[10px] text-white/40">
                      <span>Extraindo Etapas</span>
                      <span>85%</span>
                    </div>
                    <div className="h-1 w-full bg-white/10 rounded-full overflow-hidden">
                      <div className="h-full w-[85%] bg-blue-500" />
                    </div>
                  </div>
                </div>
              </motion.div>

              <motion.div 
                className="absolute -bottom-10 -left-10 w-56 h-48 glass rounded-xl z-20 p-6 animate-float"
                style={{ animationDelay: '0s' }}
              >
                <div className="flex items-center gap-2 mb-4">
                  <Sparkles size={16} className="text-purple-400" />
                  <span className="text-xs font-bold uppercase tracking-wider text-white/40">IA Sugestões</span>
                </div>
                <div className="space-y-2">
                  <div className="h-2 w-full bg-purple-400/20 rounded" />
                  <div className="h-2 w-5/6 bg-purple-400/10 rounded" />
                  <div className="mt-4 flex gap-2">
                    <div className="w-6 h-6 rounded-full bg-purple-500/20" />
                    <div className="w-6 h-6 rounded-full bg-blue-500/20" />
                  </div>
                </div>
              </motion.div>
            </div>
          </motion.div>
        </div>
      </section>

      {/* Benefits Section */}
      <section id="beneficios" className="py-24 px-8 max-w-7xl mx-auto border-t border-white/5">
        <div className="grid grid-cols-1 md:grid-cols-3 gap-12">
          <div className="space-y-4">
            <div className="w-12 h-12 bg-blue-500/10 rounded-xl flex items-center justify-center">
              <Zap className="text-blue-400" />
            </div>
            <h3 className="text-xl font-bold">Velocidade Absurda</h3>
            <p className="text-white/40 text-sm leading-relaxed">Reduza o tempo de criação de procedimentos em até 90% com nossa IA especializada em processos operacionais.</p>
          </div>
          <div className="space-y-4">
            <div className="w-12 h-12 bg-purple-500/10 rounded-xl flex items-center justify-center">
              <Shield className="text-purple-400" />
            </div>
            <h3 className="text-xl font-bold">Conformidade Total</h3>
            <p className="text-white/40 text-sm leading-relaxed">Garanta que todos os colaboradores sigam o mesmo padrão, reduzindo erros humanos e riscos operacionais.</p>
          </div>
          <div className="space-y-4">
            <div className="w-12 h-12 bg-green-500/10 rounded-xl flex items-center justify-center">
              <Layers className="text-green-400" />
            </div>
            <h3 className="text-xl font-bold">Conhecimento Vivo</h3>
            <p className="text-white/40 text-sm leading-relaxed">Seus manuais deixam de ser PDFs estáticos e se tornam uma base de dados dinâmica e fácil de atualizar.</p>
          </div>
        </div>
      </section>

      {/* How it Works Section */}
      <section id="como-funciona" className="py-24 px-8 max-w-7xl mx-auto border-t border-white/5 relative">
        <div className="absolute top-1/4 left-1/2 -translate-x-1/2 w-[50%] h-[30%] bg-blue-500/5 blur-[100px] rounded-full pointer-events-none" />
        
        <div className="text-center mb-16">
          <div className="inline-flex items-center gap-2 px-4 py-1.5 rounded-full bg-blue-500/10 border border-blue-500/20 text-blue-400 text-xs font-bold uppercase tracking-widest mb-4">
            <Cpu size={14} /> Fluxo de Trabalho
          </div>
          <h2 className="font-display text-4xl md:text-5xl font-bold mb-4">Como o POP AI funciona?</h2>
          <p className="text-white/40 max-w-xl mx-auto">Transforme procedimentos obsoletos ou rascunhos em inteligência operacional ativa em apenas 3 passos.</p>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
          {/* Step 1 */}
          <GlassCard className="relative p-8 flex flex-col justify-between group overflow-hidden">
            <div className="absolute top-0 right-0 p-4 text-7xl font-display font-extrabold text-white/[0.02] group-hover:text-white/[0.05] transition-colors">01</div>
            <div>
              <div className="w-12 h-12 bg-blue-500/10 rounded-xl flex items-center justify-center mb-6 text-blue-400 group-hover:scale-110 transition-transform">
                <FileUp size={24} />
              </div>
              <h3 className="text-xl font-bold mb-3">1. Upload ou Entrada</h3>
              <p className="text-white/50 text-sm leading-relaxed mb-6">
                Faça o upload de documentos legados (PDF, imagem, DOCX) ou inicie a criação de um novo procedimento operacional do zero utilizando nossos formulários assistidos.
              </p>
            </div>
            <div className="p-4 bg-white/5 rounded-xl border border-white/10 text-xs flex items-center gap-3">
              <div className="w-2 h-2 rounded-full bg-blue-500 animate-pulse" />
              <span className="text-white/60">Upload ultra veloz com OCR e IA</span>
            </div>
          </GlassCard>

          {/* Step 2 */}
          <GlassCard className="relative p-8 flex flex-col justify-between group overflow-hidden">
            <div className="absolute top-0 right-0 p-4 text-7xl font-display font-extrabold text-white/[0.02] group-hover:text-white/[0.05] transition-colors">02</div>
            <div>
              <div className="w-12 h-12 bg-purple-500/10 rounded-xl flex items-center justify-center mb-6 text-purple-400 group-hover:scale-110 transition-transform">
                <Sparkles size={24} />
              </div>
              <h3 className="text-xl font-bold mb-3">2. Refinamento de IA</h3>
              <p className="text-white/50 text-sm leading-relaxed mb-6">
                Nossos modelos revisam todas as informações em busca de falhas ou omissões de segurança, EPIs necessários, clareza e concisão de cada passo.
              </p>
            </div>
            <div className="p-4 bg-white/5 rounded-xl border border-white/10 text-xs flex items-center gap-3">
              <div className="w-2 h-2 rounded-full bg-purple-500 animate-pulse" />
              <span className="text-white/60">Análise de conformidade e clareza ativa</span>
            </div>
          </GlassCard>

          {/* Step 3 */}
          <GlassCard className="relative p-8 flex flex-col justify-between group overflow-hidden">
            <div className="absolute top-0 right-0 p-4 text-7xl font-display font-extrabold text-white/[0.02] group-hover:text-white/[0.05] transition-colors">03</div>
            <div>
              <div className="w-12 h-12 bg-green-500/10 rounded-xl flex items-center justify-center mb-6 text-green-400 group-hover:scale-110 transition-transform">
                <Download size={24} />
              </div>
              <h3 className="text-xl font-bold mb-3">3. Base Viva & NotebookLM</h3>
              <p className="text-white/50 text-sm leading-relaxed mb-6">
                Sincronize as aprovações, veja a prévia instantânea profissional e exporte os arquivos estruturados diretamente para alimentar o NotebookLM e treinar equipes por voz.
              </p>
            </div>
            <div className="p-4 bg-white/5 rounded-xl border border-white/10 text-xs flex items-center gap-3">
              <div className="w-2 h-2 rounded-full bg-green-500 animate-pulse" />
              <span className="text-white/60">Pronto para podcasts de treinamento</span>
            </div>
          </GlassCard>
        </div>
      </section>

      {/* Scenarios Section */}
      <section id="cenarios" className="py-24 px-8 max-w-7xl mx-auto">
        <div className="text-center mb-16">
          <h2 className="font-display text-4xl font-bold mb-4">Dois caminhos, um destino: Padronização.</h2>
          <p className="text-white/40 max-w-xl mx-auto">Não importa se você está começando do zero ou se já tem pilhas de manuais antigos.</p>
        </div>

        <div className="grid md:grid-cols-2 gap-8">
          <GlassCard className="group">
            <div className="w-12 h-12 bg-blue-500/10 rounded-xl flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <History className="text-blue-400" />
            </div>
            <h3 className="text-2xl font-bold mb-3">Minha empresa já tem POPs</h3>
            <p className="text-white/50 mb-6">Suba PDFs, fotos de manuais impressos ou textos antigos. Nossa IA extrai a estrutura, corrige falhas e moderniza o conteúdo em segundos.</p>
            <ul className="space-y-3 mb-8">
              {['Extração inteligente', 'Reorganização lógica', 'Melhoria de linguagem'].map(i => (
                <li key={i} className="flex items-center gap-2 text-sm text-white/70">
                  <CheckCircle2 size={16} className="text-blue-500" /> {i}
                </li>
              ))}
            </ul>
            <Button variant="outline" className="w-full">Ler um documento antigo</Button>
          </GlassCard>

          <GlassCard className="group">
            <div className="w-12 h-12 bg-purple-500/10 rounded-xl flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <PlusCircle className="text-purple-400" />
            </div>
            <h3 className="text-2xl font-bold mb-3">Ainda não temos processos</h3>
            <p className="text-white/50 mb-6">Responda a perguntas guiadas sobre a rotina operacional. A IA monta o procedimento estruturado seguindo as melhores práticas de gestão.</p>
            <ul className="space-y-3 mb-8">
              {['Criação guiada', 'Sugestões de segurança', 'Responsabilidades claras'].map(i => (
                <li key={i} className="flex items-center gap-2 text-sm text-white/70">
                  <CheckCircle2 size={16} className="text-purple-500" /> {i}
                </li>
              ))}
            </ul>
            <Button variant="outline" className="w-full">Criar meu primeiro POP</Button>
          </GlassCard>
        </div>
      </section>

      {/* NotebookLM Integration */}
      <section id="notebooklm" className="py-24 px-8 bg-blue-600/5 border-y border-white/5">
        <div className="max-w-7xl mx-auto flex flex-col md:flex-row items-center gap-16">
          <div className="flex-1">
            <div className="inline-block px-3 py-1 rounded-lg bg-blue-500/20 text-blue-400 text-[10px] font-bold uppercase tracking-widest mb-4">Integração</div>
            <h2 className="font-display text-4xl font-bold mb-6">Pronto para o NotebookLM</h2>
            <p className="text-white/60 text-lg mb-8 leading-relaxed">
              Gere automaticamente bases estruturadas para o NotebookLM do Google. Transforme seus POPs em podcasts de treinamento, guias de consulta rápida por voz e assistentes de IA para seus colaboradores.
            </p>
            <div className="flex items-center gap-4">
              <div className="flex -space-x-2">
                {[1,2,3].map(i => <div key={i} className="w-10 h-10 rounded-full border-2 border-[#050505] bg-white/10" />)}
              </div>
              <span className="text-sm text-white/40 font-medium">+150 empresas usando para treinamento</span>
            </div>
          </div>
          <div className="flex-1 w-full">
            <GlassCard className="glow-blue">
               <div className="flex items-center justify-between mb-6">
                 <span className="text-sm font-bold">Exportar para Base Viva</span>
                 <Sparkles size={18} className="text-blue-400" />
               </div>
               <div className="space-y-4">
                 <div className="p-4 bg-white/5 rounded-xl border border-white/10 flex items-center justify-between">
                   <div className="flex items-center gap-3">
                     <FileText size={20} className="text-blue-400" />
                     <span className="text-sm">Guia de Treinamento.txt</span>
                   </div>
                   <CheckCircle2 size={18} className="text-green-500" />
                 </div>
                 <div className="p-4 bg-white/5 rounded-xl border border-white/10 flex items-center justify-between">
                   <div className="flex items-center gap-3">
                     <Bell size={20} className="text-blue-400" />
                     <span className="text-sm">Resumo Executivo (Áudio)</span>
                   </div>
                   <CheckCircle2 size={18} className="text-green-500" />
                 </div>
                 <Button className="w-full mt-4">Gerar Base NotebookLM</Button>
               </div>
            </GlassCard>
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer className="py-20 px-8 border-t border-white/5">
        <div className="max-w-7xl mx-auto flex flex-col md:flex-row justify-between items-center gap-8">
          <div className="flex items-center gap-2">
            <div className="w-6 h-6 bg-blue-600 rounded flex items-center justify-center">
              <Zap size={14} fill="white" />
            </div>
            <span className="font-display font-bold text-lg">POP AI</span>
          </div>
          <p className="text-white/30 text-sm">© 2024 POP AI. Padronização inteligente para empresas reais.</p>
          <div className="flex gap-6 text-white/40 text-sm">
            <a href="#" className="hover:text-white transition-colors">Privacidade</a>
            <a href="#" className="hover:text-white transition-colors">Termos</a>
            <a href="#" className="hover:text-white transition-colors">Contato</a>
          </div>
        </div>
      </footer>
    </div>
  );
};

// --- App Dashboard ---

const Dashboard = ({ onNavigate }: { onNavigate: (page: string) => void }) => {
  return (
    <div className="flex min-h-screen bg-[#050505]">
      <Sidebar activePage="dashboard" onNavigate={onNavigate} />

      {/* Main Content */}
      <main className="flex-1 p-10 overflow-y-auto">
        <header className="flex justify-between items-center mb-10">
          <div>
            <h1 className="text-3xl font-bold mb-1">Olá, Marcelo</h1>
            <p className="text-white/40">Sua base de conhecimento está 15% mais organizada hoje.</p>
          </div>
          <div className="flex items-center gap-4">
            <div className="relative">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-white/20" size={18} />
              <input 
                type="text" 
                placeholder="Buscar procedimentos..." 
                className="bg-white/5 border border-white/10 rounded-xl py-2 pl-10 pr-4 text-sm focus:outline-none focus:border-blue-500/50 transition-colors w-64"
              />
            </div>
            <button className="w-10 h-10 rounded-xl glass flex items-center justify-center text-white/50 hover:text-white">
              <Bell size={20} />
            </button>
            <div className="w-10 h-10 rounded-xl bg-blue-600 flex items-center justify-center font-bold">
              M
            </div>
          </div>
        </header>

        {/* Stats */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-10">
          <GlassCard className="flex items-center gap-4">
            <div className="w-12 h-12 bg-blue-500/10 rounded-xl flex items-center justify-center">
              <FileText className="text-blue-400" />
            </div>
            <div>
              <p className="text-sm text-white/40">Total de POPs</p>
              <p className="text-2xl font-bold">12</p>
            </div>
          </GlassCard>
          <GlassCard className="flex items-center gap-4">
            <div className="w-12 h-12 bg-green-500/10 rounded-xl flex items-center justify-center">
              <CheckCircle2 className="text-green-400" />
            </div>
            <div>
              <p className="text-sm text-white/40">Publicados</p>
              <p className="text-2xl font-bold">8</p>
            </div>
          </GlassCard>
          <GlassCard className="flex items-center gap-4">
            <div className="w-12 h-12 bg-purple-500/10 rounded-xl flex items-center justify-center">
              <Sparkles className="text-purple-400" />
            </div>
            <div>
              <p className="text-sm text-white/40">Sugestões de IA</p>
              <p className="text-2xl font-bold">24</p>
            </div>
          </GlassCard>
        </div>

        {/* Recent POPs */}
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
          <div className="lg:col-span-2">
            <div className="flex justify-between items-center mb-6">
              <h2 className="text-xl font-bold">Procedimentos Recentes</h2>
              <button className="text-sm text-blue-400 hover:underline">Ver todos</button>
            </div>
            <div className="space-y-4">
              {MOCK_POPS.map(pop => (
                <GlassCard key={pop.id} className="flex items-center justify-between group cursor-pointer" onClick={() => onNavigate(`detail-${pop.id}`)}>
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 glass rounded-lg flex items-center justify-center group-hover:bg-blue-500/20 transition-colors">
                      <FileText size={20} className="text-white/40 group-hover:text-blue-400" />
                    </div>
                    <div>
                      <h4 className="font-bold">{pop.title}</h4>
                      <p className="text-xs text-white/40">{pop.area} • Atualizado em {pop.lastUpdated}</p>
                    </div>
                  </div>
                  <div className="flex items-center gap-6">
                    <span className={`text-[10px] font-bold uppercase tracking-widest px-2 py-1 rounded ${
                      pop.status === 'published' ? 'bg-green-500/10 text-green-400' : 'bg-yellow-500/10 text-yellow-400'
                    }`}>
                      {pop.status}
                    </span>
                    <ChevronRight size={18} className="text-white/20 group-hover:text-white group-hover:translate-x-1 transition-all" />
                  </div>
                </GlassCard>
              ))}
            </div>
          </div>

          <div>
            <h2 className="text-xl font-bold mb-6">Sugestões da IA</h2>
            <div className="space-y-4">
              {AI_SUGGESTIONS.map((sug, i) => (
                <div key={i} className="p-4 bg-purple-500/5 border border-purple-500/10 rounded-xl relative overflow-hidden group">
                  <div className="absolute top-0 left-0 w-1 h-full bg-purple-500/40" />
                  <p className="text-sm text-white/70 leading-relaxed">{sug}</p>
                  <button className="mt-3 text-[10px] font-bold text-purple-400 uppercase tracking-widest flex items-center gap-1 group-hover:gap-2 transition-all">
                    Aplicar Melhoria <ArrowRight size={12} />
                  </button>
                </div>
              ))}
              <div className="p-6 glass rounded-2xl border-dashed border-white/10 flex flex-col items-center text-center">
                <div className="w-12 h-12 bg-blue-500/10 rounded-full flex items-center justify-center mb-4">
                  <BookOpen size={20} className="text-blue-400" />
                </div>
                <h4 className="font-bold mb-2">NotebookLM</h4>
                <p className="text-xs text-white/40 mb-4">Seus POPs estão prontos para serem transformados em base de treinamento.</p>
                <Button variant="outline" className="w-full text-xs">Exportar Base</Button>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
};

const LibraryScreen = ({ onNavigate }: { onNavigate: (page: string) => void }) => {
  return (
    <div className="flex min-h-screen bg-[#050505]">
      <Sidebar activePage="library" onNavigate={onNavigate} />
      <main className="flex-1 p-10 overflow-y-auto">
        <header className="flex justify-between items-center mb-10">
          <div>
            <h1 className="text-3xl font-bold mb-1">Biblioteca de POPs</h1>
            <p className="text-white/40">Gerencie e organize todos os procedimentos da sua empresa.</p>
          </div>
          <Button onClick={() => onNavigate('create')}><PlusCircle size={18} /> Novo POP</Button>
        </header>

        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {MOCK_POPS.map(pop => (
            <GlassCard key={pop.id} className="flex flex-col h-full group cursor-pointer" onClick={() => onNavigate(`detail-${pop.id}`)}>
              <div className="flex justify-between items-start mb-4">
                <div className="w-10 h-10 glass rounded-lg flex items-center justify-center group-hover:bg-blue-500/20 transition-colors">
                  <FileText size={20} className="text-white/40 group-hover:text-blue-400" />
                </div>
                <span className={`text-[10px] font-bold uppercase tracking-widest px-2 py-1 rounded ${
                  pop.status === 'published' ? 'bg-green-500/10 text-green-400' : 'bg-yellow-500/10 text-yellow-400'
                }`}>
                  {pop.status}
                </span>
              </div>
              <h4 className="font-bold text-lg mb-2">{pop.title}</h4>
              <p className="text-sm text-white/40 mb-6 flex-1 line-clamp-2">{pop.objective}</p>
              <div className="pt-4 border-t border-white/5 flex justify-between items-center">
                <span className="text-[10px] text-white/30 uppercase tracking-widest">{pop.area}</span>
                <span className="text-[10px] text-white/30 uppercase tracking-widest">v{pop.version}</span>
              </div>
            </GlassCard>
          ))}
          <div 
            onClick={() => onNavigate('create')}
            className="border-2 border-dashed border-white/10 rounded-2xl p-6 flex flex-col items-center justify-center text-center glass glass-hover cursor-pointer group"
          >
            <div className="w-12 h-12 bg-white/5 rounded-full flex items-center justify-center mb-4 group-hover:scale-110 transition-transform">
              <PlusCircle size={24} className="text-white/20 group-hover:text-blue-400" />
            </div>
            <p className="text-sm font-bold text-white/40">Criar Novo Procedimento</p>
          </div>
        </div>
      </main>
    </div>
  );
};

const SettingsScreen = ({ onNavigate }: { onNavigate: (page: string) => void }) => {
  return (
    <div className="flex min-h-screen bg-[#050505]">
      <Sidebar activePage="settings" onNavigate={onNavigate} />
      <main className="flex-1 p-10 overflow-y-auto">
        <header className="mb-10">
          <h1 className="text-3xl font-bold mb-1">Configurações</h1>
          <p className="text-white/40">Gerencie sua conta, preferências e integrações.</p>
        </header>

        <div className="max-w-3xl space-y-8">
          <section>
            <h2 className="text-xl font-bold mb-4 flex items-center gap-2">
              <User size={20} className="text-blue-400" /> Perfil da Empresa
            </h2>
            <GlassCard className="space-y-4">
              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-2">
                  <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Nome da Empresa</label>
                  <input type="text" defaultValue="Minha Empresa SaaS" className="w-full bg-white/5 border border-white/10 rounded-xl p-3 text-sm focus:outline-none focus:border-blue-500" />
                </div>
                <div className="space-y-2">
                  <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Setor</label>
                  <input type="text" defaultValue="Tecnologia" className="w-full bg-white/5 border border-white/10 rounded-xl p-3 text-sm focus:outline-none focus:border-blue-500" />
                </div>
              </div>
              <div className="space-y-2">
                <label className="text-xs font-bold text-white/40 uppercase tracking-widest">E-mail Administrativo</label>
                <input type="email" defaultValue="admin@empresa.com" className="w-full bg-white/5 border border-white/10 rounded-xl p-3 text-sm focus:outline-none focus:border-blue-500" />
              </div>
              <Button className="mt-2">Salvar Alterações</Button>
            </GlassCard>
          </section>

          <section>
            <h2 className="text-xl font-bold mb-4 flex items-center gap-2">
              <Layers size={20} className="text-purple-400" /> Integrações
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <GlassCard className="flex items-center justify-between">
                <div className="flex items-center gap-3">
                  <div className="w-10 h-10 bg-blue-500/10 rounded-lg flex items-center justify-center">
                    <Zap size={20} className="text-blue-400" />
                  </div>
                  <div>
                    <h4 className="font-bold text-sm">NotebookLM</h4>
                    <p className="text-[10px] text-white/40">Conectado</p>
                  </div>
                </div>
                <div className="w-2 h-2 rounded-full bg-green-500" />
              </GlassCard>
              <GlassCard className="flex items-center justify-between opacity-50">
                <div className="flex items-center gap-3">
                  <div className="w-10 h-10 bg-white/5 rounded-lg flex items-center justify-center">
                    <Share2 size={20} className="text-white/40" />
                  </div>
                  <div>
                    <h4 className="font-bold text-sm">Slack</h4>
                    <p className="text-[10px] text-white/40">Desconectado</p>
                  </div>
                </div>
                <button className="text-[10px] font-bold text-blue-400 uppercase tracking-widest">Conectar</button>
              </GlassCard>
            </div>
          </section>

          <section>
            <h2 className="text-xl font-bold mb-4 flex items-center gap-2 text-red-400">
              <AlertCircle size={20} /> Zona de Perigo
            </h2>
            <GlassCard className="border-red-500/20">
              <p className="text-sm text-white/50 mb-4">Ao excluir sua conta, todos os seus POPs e dados de treinamento serão removidos permanentemente.</p>
              <button className="px-4 py-2 rounded-lg border border-red-500/50 text-red-500 text-sm font-bold hover:bg-red-500/10 transition-colors">
                Excluir Conta Permanentemente
              </button>
            </GlassCard>
          </section>
        </div>
      </main>
    </div>
  );
};

// --- Presentation Screen ---

const PresentationScreen = ({ onNavigate }: { onNavigate: (page: string) => void }) => {
  const handlePrint = () => {
    window.print();
  };

  return (
    <div className="flex min-h-screen bg-[#050505]">
      <div className="no-print">
        <Sidebar activePage="presentation" onNavigate={onNavigate} />
      </div>
      <main className="flex-1 p-6 md:p-10 overflow-y-auto print:p-0">
        <header className="flex flex-col sm:flex-row justify-between sm:items-center gap-4 mb-10 no-print">
          <div>
            <h1 className="text-3xl font-bold mb-1">Apresentação para o Gestor</h1>
            <p className="text-white/40">Gere e salve um relatório completo do POP AI em PDF para apresentar à diretoria.</p>
          </div>
          <Button onClick={handlePrint} className="self-start sm:self-auto"><Download size={18} /> Imprimir / Salvar PDF</Button>
        </header>

        {/* Printable Pitch Document Container */}
        <div className="max-w-4xl mx-auto space-y-10 bg-transparent text-white print:text-black">
          
          {/* Executive Header Card */}
          <GlassCard className="p-8 md:p-12 relative overflow-hidden print:border-b print:pb-8">
            <div className="absolute top-[-10%] right-[-10%] w-[50%] h-[50%] bg-blue-600/10 blur-[100px] rounded-full pointer-events-none print:hidden" />
            <div className="flex justify-between items-start mb-6">
              <div className="flex items-center gap-3">
                <div className="w-12 h-12 bg-blue-600 rounded-xl flex items-center justify-center glow-blue print:border print:border-black">
                  <Zap size={24} fill="white" className="print:text-black" />
                </div>
                <div>
                  <span className="text-[10px] font-bold text-blue-400 uppercase tracking-widest block">Proposta Executiva</span>
                  <h1 className="text-3xl font-bold tracking-tight">POP AI</h1>
                </div>
              </div>
              <div className="text-right">
                <p className="text-[10px] text-white/30 uppercase tracking-widest">Documento ID</p>
                <p className="text-sm font-mono font-bold">PE-POPAI-2024</p>
              </div>
            </div>

            <div className="border-t border-white/5 pt-6 mt-6 grid grid-cols-1 md:grid-cols-3 gap-6 text-sm">
              <div>
                <span className="text-xs text-white/30 block uppercase tracking-widest mb-1">Destinatário</span>
                <p className="font-bold">Gerência e Diretoria de Operações</p>
              </div>
              <div>
                <span className="text-xs text-white/30 block uppercase tracking-widest mb-1">Elaborado por</span>
                <p className="font-bold">Marcelo Aljesus</p>
              </div>
              <div>
                <span className="text-xs text-white/30 block uppercase tracking-widest mb-1">Tecnologia Base</span>
                <p className="font-bold text-blue-400">Gemini AI & Google NotebookLM</p>
              </div>
            </div>
          </GlassCard>

          {/* executive Summary */}
          <section className="space-y-4 print-break-inside-avoid">
            <h2 className="text-xl font-bold flex items-center gap-2 text-blue-400 border-b border-white/5 pb-2">
              <FileText size={20} /> 1. Resumo Executivo
            </h2>
            <p className="text-white/70 text-sm leading-relaxed">
              O <strong>POP AI</strong> é uma plataforma moderna de Inteligência Operacional desenhada para resolver um dos maiores gargalos de empresas em crescimento: <strong>o conhecimento operacional inativo ou desatualizado</strong>. Muitas organizações possuem centenas de Procedimentos Operacionais Padrão (POPs) antigos arquivados em PDF, imagens ou planilhas estáticas que raramente são lidos ou aplicados.
            </p>
            <p className="text-white/70 text-sm leading-relaxed">
              Nossa solução utiliza inteligência artificial de ponta para ler, compreender e reestruturar esses documentos legados instantaneamente. Além disso, a ferramenta atua ativamente na validação de conformidade de segurança e gera uma base viva de conhecimento otimizada para integração direta com ferramentas como o <strong>Google NotebookLM</strong>, permitindo o treinamento interativo de colaboradores por meio de voz e resumos de áudio automatizados.
            </p>
          </section>

          {/* Problem & Impact */}
          <section className="space-y-4 print-break-inside-avoid">
            <h2 className="text-xl font-bold flex items-center gap-2 text-red-400 border-b border-white/5 pb-2">
              <AlertCircle size={20} /> 2. O Desafio Atual (O Problema)
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
              <GlassCard className="p-6">
                <h3 className="font-bold text-white mb-2 flex items-center gap-2 text-sm uppercase">
                  <span className="w-1.5 h-1.5 rounded-full bg-red-400" /> Manuais Obsoletos
                </h3>
                <p className="text-xs text-white/50 leading-relaxed">
                  Os POPs existentes estão guardados em pastas físicas ou servidores locais desorganizados, resultando em falta de uso e desatualização constante.
                </p>
              </GlassCard>
              <GlassCard className="p-6">
                <h3 className="font-bold text-white mb-2 flex items-center gap-2 text-sm uppercase">
                  <span className="w-1.5 h-1.5 rounded-full bg-red-400" /> Onboarding Lento
                </h3>
                <p className="text-xs text-white/50 leading-relaxed">
                  Treinar novos operadores demanda horas de gerentes sêniores lendo manuais longos com linguagem técnica densa e cansativa.
                </p>
              </GlassCard>
            </div>
          </section>

          {/* Solutions & Core Features */}
          <section className="space-y-4 print-break-inside-avoid">
            <h2 className="text-xl font-bold flex items-center gap-2 text-purple-400 border-b border-white/5 pb-2">
              <Sparkles size={20} /> 3. A Solução (Funcionalidades do POP AI)
            </h2>
            <div className="space-y-3">
              <div className="flex items-start gap-4 p-4 bg-white/[0.01] border border-white/5 rounded-xl">
                <div className="w-8 h-8 rounded-lg bg-blue-500/10 flex items-center justify-center text-blue-400 flex-shrink-0">
                  <Upload size={18} />
                </div>
                <div>
                  <h4 className="font-bold text-sm">Leitura e Extração Rápida (OCR)</h4>
                  <p className="text-xs text-white/50 mt-1">Capacidade de fazer upload de arquivos antigos em PDF, imagem ou DOCX. A IA mapeia o texto original, detectando automaticamente etapas, responsabilidades, riscos e materiais.</p>
                </div>
              </div>
              <div className="flex items-start gap-4 p-4 bg-white/[0.01] border border-white/5 rounded-xl">
                <div className="w-8 h-8 rounded-lg bg-purple-500/10 flex items-center justify-center text-purple-400 flex-shrink-0">
                  <Cpu size={18} />
                </div>
                <div>
                  <h4 className="font-bold text-sm">Revisão Ativa por IA em Tempo Real</h4>
                  <p className="text-xs text-white/50 mt-1">Sistema que analisa a clareza, concisão e segurança de cada rascunho de procedimento, sugerindo correções automáticas e sinalizando a falta de EPIs ou instruções de segurança obrigatórias.</p>
                </div>
              </div>
              <div className="flex items-start gap-4 p-4 bg-white/[0.01] border border-white/5 rounded-xl">
                <div className="w-8 h-8 rounded-lg bg-green-500/10 flex items-center justify-center text-green-400 flex-shrink-0">
                  <Layers size={18} />
                </div>
                <div>
                  <h4 className="font-bold text-sm">Integração com NotebookLM</h4>
                  <p className="text-xs text-white/50 mt-1">Exportação da base de dados estruturada para o NotebookLM do Google. Isso permite que colaboradores façam perguntas por chat com respostas baseadas exclusivamente na nossa base de POPs oficiais.</p>
                </div>
              </div>
            </div>
          </section>

          {/* Strategic Benefits & Metrics */}
          <section className="space-y-4 print-break-inside-avoid">
            <h2 className="text-xl font-bold flex items-center gap-2 text-green-400 border-b border-white/5 pb-2">
              <Layers size={20} /> 4. Benefícios Estratégicos & Retorno (ROI)
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
              <GlassCard className="text-center p-6 flex flex-col justify-center">
                <p className="text-3xl font-bold text-blue-400">-80%</p>
                <p className="text-xs font-bold uppercase tracking-widest text-white/40 mt-1">Tempo de Criação</p>
                <p className="text-[10px] text-white/30 mt-2">Redução drástica no tempo necessário para planejar, redigir e formatar novos manuais operacionais.</p>
              </GlassCard>
              <GlassCard className="text-center p-6 flex flex-col justify-center">
                <p className="text-3xl font-bold text-purple-400">90%</p>
                <p className="text-xs font-bold uppercase tracking-widest text-white/40 mt-1">Retenção de Onboarding</p>
                <p className="text-[10px] text-white/30 mt-2">Adoção ágil de novos operadores através de áudios gerados por IA e buscas rápidas de dúvidas operacionais.</p>
              </GlassCard>
              <GlassCard className="text-center p-6 flex flex-col justify-center">
                <p className="text-3xl font-bold text-green-400">Zero</p>
                <p className="text-xs font-bold uppercase tracking-widest text-white/40 mt-1">Falhas Críticas</p>
                <p className="text-[10px] text-white/30 mt-2">Maior conformidade técnica e redução de acidentes graças à validação de segurança da IA do POP AI.</p>
              </GlassCard>
            </div>
          </section>

          {/* Implementation Roadmap */}
          <section className="space-y-4 print-break-inside-avoid">
            <h2 className="text-xl font-bold flex items-center gap-2 text-white border-b border-white/5 pb-2">
              <History size={20} /> 5. Cronograma de Implantação Rápida
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
              <div className="p-4 bg-white/5 rounded-xl border border-white/10">
                <p className="text-xs font-bold text-blue-400 uppercase tracking-widest mb-1">Fase 1: Semana 1</p>
                <h4 className="font-bold text-sm mb-2">Mapeamento & OCR</h4>
                <p className="text-xs text-white/40">Inventário de POPs antigos e conversão inteligente com IA para formato editável estruturado.</p>
              </div>
              <div className="p-4 bg-white/5 rounded-xl border border-white/10">
                <p className="text-xs font-bold text-purple-400 uppercase tracking-widest mb-1">Fase 2: Semana 2</p>
                <h4 className="font-bold text-sm mb-2">Homologação Técnica</h4>
                <p className="text-xs text-white/40">Ajuste de fluxos, adição de revisores, aprovadores e gerentes para publicação oficial dos POPs revisados.</p>
              </div>
              <div className="p-4 bg-white/5 rounded-xl border border-white/10">
                <p className="text-xs font-bold text-green-400 uppercase tracking-widest mb-1">Fase 3: Semana 3</p>
                <h4 className="font-bold text-sm mb-2">Base de Voz ativa</h4>
                <p className="text-xs text-white/40">Sincronização com o NotebookLM e lançamento do assistente de treinamento interativo para equipes de campo.</p>
              </div>
            </div>
          </section>

          {/* Signoff block */}
          <section className="pt-10 border-t border-white/5 print-break-inside-avoid">
            <div className="flex flex-col sm:flex-row justify-between items-start gap-8">
              <div>
                <p className="text-xs text-white/30 uppercase tracking-widest">Aprovação de Iniciativa</p>
                <p className="text-xs text-white/50 mt-2">Este projeto visa automatizar processos administrativos, elevar a segurança operacional e acelerar o tempo de onboarding na nossa corporação.</p>
              </div>
              <div className="w-full sm:w-64 border-t border-white/20 pt-4 text-center">
                <p className="text-xs font-medium">Assinatura do Gestor</p>
                <p className="text-[10px] text-white/30 uppercase tracking-widest mt-1">Data: ____/____/2024</p>
              </div>
            </div>
          </section>

        </div>
      </main>
    </div>
  );
};

// --- Upload Screen ---

const UploadScreen = ({ onBack }: { onBack: () => void }) => {
  const [isScanning, setIsScanning] = useState(false);
  const [progress, setProgress] = useState(0);

  const handleUpload = () => {
    setIsScanning(true);
    let p = 0;
    const interval = setInterval(() => {
      p += 5;
      setProgress(p);
      if (p >= 100) {
        clearInterval(interval);
        setTimeout(() => onBack(), 500);
      }
    }, 100);
  };

  return (
    <div className="min-h-screen bg-[#050505] p-10 flex flex-col items-center justify-center">
      <div className="max-w-2xl w-full">
        <button onClick={onBack} className="flex items-center gap-2 text-white/40 hover:text-white mb-8 transition-colors">
          <ChevronRight size={20} className="rotate-180" /> Voltar ao Dashboard
        </button>

        <h1 className="text-4xl font-bold mb-4">Ler Procedimento Antigo</h1>
        <p className="text-white/40 mb-10">Arraste um PDF, imagem ou cole o texto. Nossa IA vai estruturar tudo para você.</p>

        {!isScanning ? (
          <div 
            onClick={handleUpload}
            className="border-2 border-dashed border-white/10 rounded-3xl p-20 flex flex-col items-center justify-center glass glass-hover cursor-pointer group"
          >
            <div className="w-20 h-20 bg-blue-600/10 rounded-2xl flex items-center justify-center mb-6 group-hover:scale-110 transition-transform glow-blue">
              <FileUp size={40} className="text-blue-400" />
            </div>
            <p className="text-xl font-bold mb-2">Arraste seus arquivos aqui</p>
            <p className="text-white/30 text-sm mb-8">PDF, JPG, PNG ou DOCX (Max 10MB)</p>
            <div className="flex gap-4">
              <Button variant="secondary"><Camera size={18} /> Usar Câmera</Button>
              <Button>Selecionar Arquivo</Button>
            </div>
          </div>
        ) : (
          <GlassCard className="p-12 flex flex-col items-center">
            <div className="relative w-32 h-32 mb-8">
              <div className="absolute inset-0 border-4 border-blue-500/20 rounded-full" />
              <svg className="w-full h-full -rotate-90">
                <circle 
                  cx="64" cy="64" r="60" 
                  fill="none" 
                  stroke="currentColor" 
                  strokeWidth="8" 
                  strokeDasharray={377}
                  strokeDashoffset={377 - (377 * progress) / 100}
                  className="text-blue-500 transition-all duration-300"
                />
              </svg>
              <div className="absolute inset-0 flex items-center justify-center">
                <span className="text-2xl font-bold">{progress}%</span>
              </div>
            </div>
            <h3 className="text-2xl font-bold mb-2">IA Analisando Documento...</h3>
            <p className="text-white/40 text-center max-w-sm">Extraindo etapas, identificando riscos e estruturando responsabilidades.</p>
            <div className="mt-8 w-full space-y-2">
               <div className="flex justify-between text-[10px] text-white/40 uppercase tracking-widest">
                 <span>OCR Ativo</span>
                 <span className="text-green-400">OK</span>
               </div>
               <div className="flex justify-between text-[10px] text-white/40 uppercase tracking-widest">
                 <span>Mapeamento de Fluxo</span>
                 <span className={progress > 40 ? "text-green-400" : "text-white/20"}>{progress > 40 ? "OK" : "Pendente"}</span>
               </div>
               <div className="flex justify-between text-[10px] text-white/40 uppercase tracking-widest">
                 <span>Sugestões de Melhoria</span>
                 <span className={progress > 80 ? "text-green-400" : "text-white/20"}>{progress > 80 ? "OK" : "Pendente"}</span>
               </div>
            </div>
          </GlassCard>
        )}
      </div>
    </div>
  );
};

const CreateScreen = ({ onNavigate }: { onNavigate: (page: string) => void }) => {
  const [isGenerating, setIsGenerating] = useState(false);
  const [isAnalyzing, setIsAnalyzing] = useState(false);
  const [isReviewingFile, setIsReviewingFile] = useState(false);
  const [uploadedFile, setUploadedFile] = useState<File | null>(null);
  const [suggestions, setSuggestions] = useState<any[]>([]);
  const [formData, setFormData] = useState({ 
    title: '', 
    area: '', 
    responsible: '', 
    manager: '',
    reviewer: '',
    approver: '',
    preparedBy: '',
    objective: '',
    materials: [''],
    steps: [{ title: '', description: '' }],
    risks: [''],
    observations: ''
  });

  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    if (e.target.files && e.target.files[0]) {
      setUploadedFile(e.target.files[0]);
    }
  };

  const handleFileReview = () => {
    if (!uploadedFile) return;
    setIsReviewingFile(true);
    
    // Mocking AI file analysis
    setTimeout(() => {
      const fileSuggestions = [
        {
          id: 'file-sug-1',
          type: 'clarity',
          icon: <Eye size={14} />,
          text: `Baseado no arquivo "${uploadedFile.name}", o objetivo pode ser mais específico.`,
          improvement: 'Estabelecer diretrizes para a manutenção preventiva de equipamentos industriais, visando reduzir paradas não programadas.',
          targetField: 'objective'
        },
        {
          id: 'file-sug-2',
          type: 'safety',
          icon: <Shield size={14} />,
          text: 'Detectamos falta de menção a bloqueio de energia (LOTO) no documento enviado.',
          improvement: 'Realizar o bloqueio e etiquetagem de todas as fontes de energia antes de iniciar a intervenção.',
          targetField: 'risks',
          targetIndex: 0
        }
      ];
      
      setSuggestions(prev => [...fileSuggestions, ...prev]);
      setIsReviewingFile(false);
    }, 2000);
  };

  const handleGenerate = () => {
    if (!formData.title) return;
    setIsGenerating(true);
    setTimeout(() => {
      setIsGenerating(false);
      onNavigate('dashboard'); // Redirect to dashboard after "saving"
    }, 2000);
  };

  const analyzeWithAI = () => {
    setIsAnalyzing(true);
    // Mocking AI analysis logic
    setTimeout(() => {
      const newSuggestions = [];
      
      if (formData.objective && formData.objective.length > 10) {
        newSuggestions.push({
          id: Math.random().toString(36).substr(2, 9),
          type: 'clarity',
          icon: <Eye size={14} />,
          text: 'O objetivo pode ser mais direto para facilitar o entendimento rápido.',
          improvement: 'Garantir a funcionalidade e higiene do sistema de climatização através de limpeza técnica periódica.',
          targetField: 'objective'
        });
      }
      
      if (formData.steps.some(s => s.description.length > 50)) {
        const longStepIndex = formData.steps.findIndex(s => s.description.length > 50);
        newSuggestions.push({
          id: Math.random().toString(36).substr(2, 9),
          type: 'conciseness',
          icon: <Scissors size={14} />,
          text: `A descrição da etapa ${longStepIndex + 1} está muito longa. Podemos resumir?`,
          improvement: 'Remova os filtros frontais e lave-os com água corrente e detergente neutro, secando à sombra.',
          targetField: 'steps',
          targetIndex: longStepIndex
        });
      }

      if (formData.risks.length > 0 && !formData.risks.some(r => r.toLowerCase().includes('epi'))) {
        newSuggestions.push({
          id: Math.random().toString(36).substr(2, 9),
          type: 'safety',
          icon: <Shield size={14} />,
          text: 'Recomendamos incluir o uso de EPIs específicos para este procedimento.',
          improvement: 'Uso obrigatório de luvas de proteção, máscara e óculos de segurança durante a limpeza.',
          targetField: 'risks',
          targetIndex: 0
        });
      }

      setSuggestions(newSuggestions);
      setIsAnalyzing(false);
    }, 1500);
  };

  const applySuggestion = (suggestion: any) => {
    const newFormData = { ...formData };
    if (suggestion.targetField === 'objective') {
      newFormData.objective = suggestion.improvement;
    } else if (suggestion.targetField === 'steps' && suggestion.targetIndex !== undefined) {
      newFormData.steps[suggestion.targetIndex].description = suggestion.improvement;
    } else if (suggestion.targetField === 'risks' && suggestion.targetIndex !== undefined) {
      if (newFormData.risks[suggestion.targetIndex] === '') {
        newFormData.risks[suggestion.targetIndex] = suggestion.improvement;
      } else {
        newFormData.risks = [...newFormData.risks, suggestion.improvement];
      }
    }
    setFormData(newFormData);
    setSuggestions(suggestions.filter(s => s.id !== suggestion.id));
  };

  const dismissSuggestion = (id: string) => {
    setSuggestions(suggestions.filter(s => s.id !== id));
  };

  const addField = (field: 'materials' | 'risks') => {
    setFormData({ ...formData, [field]: [...formData[field], ''] });
  };

  const updateField = (field: 'materials' | 'risks', index: number, value: string) => {
    const newList = [...formData[field]];
    newList[index] = value;
    setFormData({ ...formData, [field]: newList });
  };

  const removeField = (field: 'materials' | 'risks', index: number) => {
    const newList = [...formData[field]];
    newList.splice(index, 1);
    setFormData({ ...formData, [field]: newList });
  };

  const addStep = () => {
    setFormData({ ...formData, steps: [...formData.steps, { title: '', description: '' }] });
  };

  const updateStep = (index: number, field: 'title' | 'description', value: string) => {
    const newSteps = [...formData.steps];
    newSteps[index] = { ...newSteps[index], [field]: value };
    setFormData({ ...formData, steps: newSteps });
  };

  const removeStep = (index: number) => {
    const newSteps = [...formData.steps];
    newSteps.splice(index, 1);
    setFormData({ ...formData, steps: newSteps });
  };

  return (
    <div className="min-h-screen bg-[#050505] p-10">
      <div className="max-w-7xl mx-auto">
        <button onClick={() => onNavigate('dashboard')} className="flex items-center gap-2 text-white/40 hover:text-white mb-8 transition-colors">
          <ChevronRight size={20} className="rotate-180" /> Voltar
        </button>
        
        <div className="grid lg:grid-cols-2 gap-12 items-start">
          <div className="space-y-10 pb-20">
            <div>
              <h1 className="text-4xl font-bold mb-2">Criar Novo POP</h1>
              <p className="text-white/40">Preencha os detalhes abaixo para construir seu procedimento padrão.</p>
            </div>

            <div className="space-y-8">
              {/* File Upload Section */}
              <section className="space-y-6">
                <h2 className="text-sm font-bold text-blue-400 uppercase tracking-widest flex items-center gap-2">
                  <FileUp size={16} /> Analisar Documento Existente
                </h2>
                <GlassCard className="border-dashed border-white/10 p-8 flex flex-col items-center text-center">
                  {!uploadedFile ? (
                    <>
                      <div className="w-12 h-12 bg-blue-500/10 rounded-full flex items-center justify-center mb-4">
                        <Upload size={20} className="text-blue-400" />
                      </div>
                      <p className="text-sm font-medium mb-2">Tem um POP antigo em PDF ou DOCX?</p>
                      <p className="text-xs text-white/40 mb-6">Suba o arquivo para que a IA sugira melhorias baseadas nele.</p>
                      <label className="cursor-pointer">
                        <input type="file" className="hidden" accept=".pdf,.docx,.doc" onChange={handleFileChange} />
                        <span className="px-4 py-2 bg-white/5 border border-white/10 rounded-lg text-xs font-bold hover:bg-white/10 transition-colors">
                          Selecionar Arquivo
                        </span>
                      </label>
                    </>
                  ) : (
                    <div className="w-full">
                      <div className="flex items-center justify-between p-4 bg-white/5 rounded-xl border border-white/10 mb-6">
                        <div className="flex items-center gap-3">
                          <FileText size={20} className="text-blue-400" />
                          <div className="text-left">
                            <p className="text-sm font-medium truncate max-w-[200px]">{uploadedFile.name}</p>
                            <p className="text-[10px] text-white/40">{(uploadedFile.size / 1024).toFixed(1)} KB</p>
                          </div>
                        </div>
                        <button onClick={() => setUploadedFile(null)} className="text-white/20 hover:text-red-400">
                          <X size={18} />
                        </button>
                      </div>
                      <Button 
                        onClick={handleFileReview} 
                        className="w-full" 
                        disabled={isReviewingFile}
                      >
                        {isReviewingFile ? (
                          <span className="flex items-center gap-2">
                            <motion.div animate={{ rotate: 360 }} transition={{ repeat: Infinity, duration: 1, ease: "linear" }}>
                              <Sparkles size={16} />
                            </motion.div>
                            Analisando Arquivo...
                          </span>
                        ) : (
                          <span className="flex items-center gap-2">
                            <Sparkles size={16} /> Iniciar Revisão por IA
                          </span>
                        )}
                      </Button>
                    </div>
                  )}
                </GlassCard>
              </section>

              {/* Basic Info */}
              <section className="space-y-6">
                <h2 className="text-sm font-bold text-blue-400 uppercase tracking-widest flex items-center gap-2">
                  <FileText size={16} /> Informações Gerais
                </h2>
                <div className="space-y-4">
                  <div className="space-y-2">
                    <div className="flex items-center gap-2">
                      <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Nome do Procedimento</label>
                      <Tooltip text="Dê um título claro e direto ao processo. Ex: 'Limpeza de Filtros de AC'.">
                        <Info size={12} className="text-white/20" />
                      </Tooltip>
                    </div>
                    <input 
                      type="text" 
                      placeholder="Ex: Limpeza de Ar Condicionado" 
                      className="w-full bg-white/5 border border-white/10 rounded-xl p-4 focus:outline-none focus:border-blue-500 transition-colors" 
                      value={formData.title}
                      onChange={(e) => setFormData({...formData, title: e.target.value})}
                    />
                  </div>
                  <div className="grid grid-cols-2 gap-4">
                    <div className="space-y-2">
                      <div className="flex items-center gap-2">
                        <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Área / Setor</label>
                        <Tooltip text="Identifique o departamento responsável. Ex: 'Manutenção', 'RH'.">
                          <Info size={12} className="text-white/20" />
                        </Tooltip>
                      </div>
                      <input 
                        type="text" 
                        placeholder="Ex: Manutenção" 
                        className="w-full bg-white/5 border border-white/10 rounded-xl p-4 focus:outline-none focus:border-blue-500 transition-colors" 
                        value={formData.area}
                        onChange={(e) => setFormData({...formData, area: e.target.value})}
                      />
                    </div>
                    <div className="space-y-2">
                      <div className="flex items-center gap-2">
                        <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Responsável</label>
                        <Tooltip text="Cargo ou função que executa a tarefa. Ex: 'Técnico Nível 1'.">
                          <Info size={12} className="text-white/20" />
                        </Tooltip>
                      </div>
                      <input 
                        type="text" 
                        placeholder="Ex: Técnico de Refrigeração" 
                        className="w-full bg-white/5 border border-white/10 rounded-xl p-4 focus:outline-none focus:border-blue-500 transition-colors" 
                        value={formData.responsible}
                        onChange={(e) => setFormData({...formData, responsible: e.target.value})}
                      />
                    </div>
                  </div>
                  <div className="space-y-2">
                    <div className="flex items-center gap-2">
                      <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Objetivo</label>
                      <Tooltip text="Descreva o que se pretende alcançar com este procedimento.">
                        <Info size={12} className="text-white/20" />
                      </Tooltip>
                    </div>
                    <textarea 
                      placeholder="Qual o resultado esperado deste processo?" 
                      className="w-full bg-white/5 border border-white/10 rounded-xl p-4 h-24 focus:outline-none focus:border-blue-500 transition-colors resize-none" 
                      value={formData.objective}
                      onChange={(e) => setFormData({...formData, objective: e.target.value})}
                    />
                  </div>
                </div>
              </section>

              {/* Document Control */}
              <section className="space-y-6">
                <h2 className="text-sm font-bold text-blue-400 uppercase tracking-widest flex items-center gap-2">
                  <User size={16} /> Controle de Documento
                </h2>
                <div className="space-y-4">
                  <div className="grid grid-cols-2 gap-4">
                    <div className="space-y-2">
                      <div className="flex items-center gap-2">
                        <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Elaborado Por</label>
                        <Tooltip text="Nome da pessoa que redigiu este documento.">
                          <Info size={12} className="text-white/20" />
                        </Tooltip>
                      </div>
                      <input 
                        type="text" 
                        placeholder="Nome do elaborador" 
                        className="w-full bg-white/5 border border-white/10 rounded-xl p-4 focus:outline-none focus:border-blue-500 transition-colors" 
                        value={formData.preparedBy}
                        onChange={(e) => setFormData({...formData, preparedBy: e.target.value})}
                      />
                    </div>
                    <div className="space-y-2">
                      <div className="flex items-center gap-2">
                        <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Revisor</label>
                        <Tooltip text="Pessoa que validou tecnicamente o conteúdo.">
                          <Info size={12} className="text-white/20" />
                        </Tooltip>
                      </div>
                      <input 
                        type="text" 
                        placeholder="Nome do revisor" 
                        className="w-full bg-white/5 border border-white/10 rounded-xl p-4 focus:outline-none focus:border-blue-500 transition-colors" 
                        value={formData.reviewer}
                        onChange={(e) => setFormData({...formData, reviewer: e.target.value})}
                      />
                    </div>
                  </div>
                  <div className="grid grid-cols-2 gap-4">
                    <div className="space-y-2">
                      <div className="flex items-center gap-2">
                        <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Aprovador</label>
                        <Tooltip text="Autoridade que deu o aval final para publicação.">
                          <Info size={12} className="text-white/20" />
                        </Tooltip>
                      </div>
                      <input 
                        type="text" 
                        placeholder="Nome do aprovador" 
                        className="w-full bg-white/5 border border-white/10 rounded-xl p-4 focus:outline-none focus:border-blue-500 transition-colors" 
                        value={formData.approver}
                        onChange={(e) => setFormData({...formData, approver: e.target.value})}
                      />
                    </div>
                    <div className="space-y-2">
                      <div className="flex items-center gap-2">
                        <label className="text-xs font-bold text-white/40 uppercase tracking-widest">Gerente</label>
                        <Tooltip text="Gestor direto da área onde o POP será aplicado.">
                          <Info size={12} className="text-white/20" />
                        </Tooltip>
                      </div>
                      <input 
                        type="text" 
                        placeholder="Nome do gerente" 
                        className="w-full bg-white/5 border border-white/10 rounded-xl p-4 focus:outline-none focus:border-blue-500 transition-colors" 
                        value={formData.manager}
                        onChange={(e) => setFormData({...formData, manager: e.target.value})}
                      />
                    </div>
                  </div>
                </div>
              </section>

              {/* Materials */}
              <section className="space-y-6">
                <div className="flex items-center gap-2">
                  <h2 className="text-sm font-bold text-blue-400 uppercase tracking-widest flex items-center gap-2">
                    <Layers size={16} /> Materiais Necessários
                  </h2>
                  <Tooltip text="Liste ferramentas, EPIs ou insumos. Ex: 'Chave 10mm', 'Máscara N95'.">
                    <Info size={12} className="text-white/20" />
                  </Tooltip>
                </div>
                <div className="space-y-3">
                  {formData.materials.map((material, index) => (
                    <div key={index} className="flex gap-2">
                      <input 
                        type="text" 
                        placeholder="Ex: Chave de fenda, Pano úmido..." 
                        className="flex-1 bg-white/5 border border-white/10 rounded-xl p-3 text-sm focus:outline-none focus:border-blue-500 transition-colors" 
                        value={material}
                        onChange={(e) => updateField('materials', index, e.target.value)}
                      />
                      {formData.materials.length > 1 && (
                        <button 
                          onClick={() => removeField('materials', index)}
                          className="p-3 text-white/20 hover:text-red-400 transition-colors"
                        >
                          <PlusCircle size={18} className="rotate-45" />
                        </button>
                      )}
                    </div>
                  ))}
                  <button 
                    onClick={() => addField('materials')}
                    className="text-xs font-bold text-blue-400 uppercase tracking-widest flex items-center gap-2 hover:text-blue-300 transition-colors"
                  >
                    <PlusCircle size={14} /> Adicionar Material
                  </button>
                </div>
              </section>

              {/* Steps */}
              <section className="space-y-6">
                <div className="flex items-center gap-2">
                  <h2 className="text-sm font-bold text-blue-400 uppercase tracking-widest flex items-center gap-2">
                    <History size={16} /> Etapas do Processo
                  </h2>
                  <Tooltip text="Divida o processo em passos lógicos e sequenciais.">
                    <Info size={12} className="text-white/20" />
                  </Tooltip>
                </div>
                <div className="space-y-4">
                  {formData.steps.map((step, index) => (
                    <div key={index} className="p-4 bg-white/5 border border-white/10 rounded-xl space-y-3 relative group">
                      <div className="flex justify-between items-center">
                        <span className="text-[10px] font-bold text-white/20 uppercase tracking-widest">Passo {index + 1}</span>
                        {formData.steps.length > 1 && (
                          <button 
                            onClick={() => removeStep(index)}
                            className="text-white/20 hover:text-red-400 transition-colors"
                          >
                            <PlusCircle size={14} className="rotate-45" />
                          </button>
                        )}
                      </div>
                      <input 
                        type="text" 
                        placeholder="Título da etapa" 
                        className="w-full bg-transparent border-b border-white/5 py-2 text-sm font-bold focus:outline-none focus:border-blue-500 transition-colors" 
                        value={step.title}
                        onChange={(e) => updateStep(index, 'title', e.target.value)}
                      />
                      <textarea 
                        placeholder="Descrição detalhada do que deve ser feito..." 
                        className="w-full bg-transparent py-2 text-sm text-white/50 focus:outline-none focus:border-blue-500 transition-colors resize-none h-20" 
                        value={step.description}
                        onChange={(e) => updateStep(index, 'description', e.target.value)}
                      />
                    </div>
                  ))}
                  <button 
                    onClick={addStep}
                    className="w-full py-4 border-2 border-dashed border-white/5 rounded-xl text-xs font-bold text-white/20 uppercase tracking-widest hover:border-blue-500/30 hover:text-blue-400 transition-all"
                  >
                    <PlusCircle size={14} className="inline mr-2" /> Adicionar Nova Etapa
                  </button>
                </div>
              </section>

              {/* Risks */}
              <section className="space-y-6">
                <div className="flex items-center gap-2">
                  <h2 className="text-sm font-bold text-red-400 uppercase tracking-widest flex items-center gap-2">
                    <Shield size={16} /> Riscos e Segurança
                  </h2>
                  <Tooltip text="Identifique perigos e medidas preventivas. Ex: 'Risco de queda'.">
                    <Info size={12} className="text-white/20" />
                  </Tooltip>
                </div>
                <div className="space-y-3">
                  {formData.risks.map((risk, index) => (
                    <div key={index} className="flex gap-2">
                      <input 
                        type="text" 
                        placeholder="Ex: Risco de choque elétrico, Queda de altura..." 
                        className="flex-1 bg-white/5 border border-white/10 rounded-xl p-3 text-sm focus:outline-none focus:border-red-500/50 transition-colors" 
                        value={risk}
                        onChange={(e) => updateField('risks', index, e.target.value)}
                      />
                      {formData.risks.length > 1 && (
                        <button 
                          onClick={() => removeField('risks', index)}
                          className="p-3 text-white/20 hover:text-red-400 transition-colors"
                        >
                          <PlusCircle size={18} className="rotate-45" />
                        </button>
                      )}
                    </div>
                  ))}
                  <button 
                    onClick={() => addField('risks')}
                    className="text-xs font-bold text-red-400 uppercase tracking-widest flex items-center gap-2 hover:text-red-300 transition-colors"
                  >
                    <PlusCircle size={14} /> Adicionar Risco
                  </button>
                </div>
              </section>

              {/* Observations */}
              <section className="space-y-6">
                <div className="flex items-center gap-2">
                  <h2 className="text-sm font-bold text-white/40 uppercase tracking-widest flex items-center gap-2">
                    <AlertCircle size={16} /> Observações Adicionais
                  </h2>
                  <Tooltip text="Informações extras, referências normativas ou avisos.">
                    <Info size={12} className="text-white/20" />
                  </Tooltip>
                </div>
                <textarea 
                  placeholder="Notas extras, referências ou avisos importantes..." 
                  className="w-full bg-white/5 border border-white/10 rounded-xl p-4 h-24 focus:outline-none focus:border-blue-500 transition-colors resize-none" 
                  value={formData.observations}
                  onChange={(e) => setFormData({...formData, observations: e.target.value})}
                />
              </section>

              {/* AI Suggestions Section */}
              <section className="space-y-6 pt-6 border-t border-white/5">
                <div className="flex justify-between items-center">
                  <h2 className="text-sm font-bold text-purple-400 uppercase tracking-widest flex items-center gap-2">
                    <Sparkles size={16} /> Sugestões de Melhoria (IA)
                  </h2>
                  <button 
                    onClick={analyzeWithAI}
                    disabled={isAnalyzing}
                    className="text-[10px] font-bold text-blue-400 uppercase tracking-widest hover:text-blue-300 transition-colors disabled:opacity-50"
                  >
                    {isAnalyzing ? 'Analisando...' : 'Analisar com IA'}
                  </button>
                </div>

                <AnimatePresence>
                  {suggestions.length > 0 ? (
                    <div className="space-y-4">
                      {suggestions.map((sug) => (
                        <motion.div 
                          key={sug.id}
                          initial={{ opacity: 0, height: 0 }}
                          animate={{ opacity: 1, height: 'auto' }}
                          exit={{ opacity: 0, height: 0 }}
                          className="p-4 bg-purple-500/5 border border-purple-500/10 rounded-xl relative overflow-hidden group"
                        >
                          <div className={`absolute top-0 left-0 w-1 h-full ${
                            sug.type === 'safety' ? 'bg-red-500/40' : 
                            sug.type === 'conciseness' ? 'bg-blue-500/40' : 'bg-purple-500/40'
                          }`} />
                          <div className="flex justify-between items-start mb-2">
                            <div className="flex items-center gap-2 text-[10px] font-bold uppercase tracking-widest text-white/40">
                              {sug.icon}
                              <span>{sug.type === 'safety' ? 'Segurança' : sug.type === 'conciseness' ? 'Concisão' : 'Clareza'}</span>
                            </div>
                            <button 
                              onClick={() => dismissSuggestion(sug.id)}
                              className="text-white/20 hover:text-white transition-colors"
                            >
                              <X size={14} />
                            </button>
                          </div>
                          <p className="text-sm text-white/70 leading-relaxed mb-4">{sug.text}</p>
                          <div className="flex gap-3">
                            <button 
                              onClick={() => applySuggestion(sug)}
                              className="text-[10px] font-bold text-purple-400 uppercase tracking-widest flex items-center gap-1 hover:text-purple-300 transition-all"
                            >
                              Aplicar Melhoria <ArrowRight size={12} />
                            </button>
                          </div>
                        </motion.div>
                      ))}
                    </div>
                  ) : !isAnalyzing && (
                    <div className="p-8 border border-dashed border-white/5 rounded-xl flex flex-col items-center text-center">
                      <p className="text-xs text-white/20 italic">Clique em "Analisar com IA" para receber sugestões de clareza, concisão e segurança.</p>
                    </div>
                  )}
                </AnimatePresence>
              </section>

              <Button onClick={handleGenerate} className="w-full py-6 text-lg" disabled={isGenerating}>
                {isGenerating ? (
                  <span className="flex items-center gap-3">
                    <motion.div animate={{ rotate: 360 }} transition={{ repeat: Infinity, duration: 1, ease: "linear" }}>
                      <Sparkles size={24} />
                    </motion.div>
                    Finalizando Procedimento...
                  </span>
                ) : (
                  <span className="flex items-center gap-3">Salvar e Publicar POP <CheckCircle2 size={24} /></span>
                )}
              </Button>
            </div>
          </div>

          {/* Real-time Preview */}
          <div className="hidden lg:block sticky top-10">
            <div className="flex justify-between items-center mb-4">
              <p className="text-sm font-bold text-white/40 uppercase tracking-widest">Prévia do Documento</p>
              <div className="flex gap-2">
                <div className="w-2 h-2 rounded-full bg-green-500 animate-pulse" />
                <span className="text-[10px] text-white/40 uppercase tracking-widest">Sincronizado</span>
              </div>
            </div>
            
            <GlassCard className="min-h-[800px] max-h-[85vh] overflow-y-auto p-10 bg-white/[0.02] border-white/5 scrollbar-hide">
              {formData.title || formData.objective || formData.steps[0].title ? (
                <div className="space-y-8">
                  {/* Header */}
                  <div className="border-b border-white/5 pb-8">
                    <div className="flex justify-between items-start mb-6">
                      <div className="w-12 h-12 bg-blue-600 rounded-xl flex items-center justify-center glow-blue">
                        <Zap size={24} fill="white" />
                      </div>
                      <div className="text-right">
                        <p className="text-[10px] text-white/30 uppercase tracking-widest">Versão</p>
                        <p className="text-lg font-bold">1.0.0</p>
                      </div>
                    </div>
                    <h2 className="text-3xl font-bold mb-2">{formData.title || 'Título do Procedimento'}</h2>
                    <div className="flex gap-4 text-xs text-white/40 uppercase tracking-widest">
                      <span>{formData.area || 'Área não definida'}</span>
                      <span>•</span>
                      <span>{formData.responsible || 'Responsável não definido'}</span>
                    </div>
                    
                    <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mt-6 pt-6 border-t border-white/5">
                      <div>
                        <p className="text-[10px] text-white/30 uppercase tracking-widest mb-1">Elaborado Por</p>
                        <p className="text-xs font-medium text-white/70">{formData.preparedBy || '-'}</p>
                      </div>
                      <div>
                        <p className="text-[10px] text-white/30 uppercase tracking-widest mb-1">Revisor</p>
                        <p className="text-xs font-medium text-white/70">{formData.reviewer || '-'}</p>
                      </div>
                      <div>
                        <p className="text-[10px] text-white/30 uppercase tracking-widest mb-1">Aprovador</p>
                        <p className="text-xs font-medium text-white/70">{formData.approver || '-'}</p>
                      </div>
                      <div>
                        <p className="text-[10px] text-white/30 uppercase tracking-widest mb-1">Gerente</p>
                        <p className="text-xs font-medium text-white/70">{formData.manager || '-'}</p>
                      </div>
                    </div>
                  </div>

                  {/* Objective */}
                  {formData.objective && (
                    <div className="space-y-2">
                      <h4 className="text-[10px] font-bold text-blue-400 uppercase tracking-widest">Objetivo</h4>
                      <p className="text-sm text-white/70 leading-relaxed">{formData.objective}</p>
                    </div>
                  )}

                  {/* Materials */}
                  {formData.materials.some(m => m) && (
                    <div className="space-y-3">
                      <h4 className="text-[10px] font-bold text-blue-400 uppercase tracking-widest">Materiais Necessários</h4>
                      <div className="flex flex-wrap gap-2">
                        {formData.materials.filter(m => m).map((m, i) => (
                          <span key={i} className="px-3 py-1 bg-white/5 border border-white/10 rounded-full text-xs text-white/60">
                            {m}
                          </span>
                        ))}
                      </div>
                    </div>
                  )}

                  {/* Steps */}
                  <div className="space-y-6">
                    <h4 className="text-[10px] font-bold text-blue-400 uppercase tracking-widest">Execução Passo a Passo</h4>
                    <div className="space-y-6">
                      {formData.steps.map((step, i) => (
                        <div key={i} className="flex gap-4">
                          <div className="w-6 h-6 rounded-full bg-blue-600/20 text-blue-400 flex items-center justify-center text-[10px] font-bold flex-shrink-0 mt-1">
                            {i + 1}
                          </div>
                          <div className="space-y-1">
                            <h5 className="text-sm font-bold text-white/90">{step.title || `Passo ${i + 1}`}</h5>
                            <p className="text-xs text-white/40 leading-relaxed">{step.description || 'Aguardando descrição...'}</p>
                          </div>
                        </div>
                      ))}
                    </div>
                  </div>

                  {/* Risks */}
                  {formData.risks.some(r => r) && (
                    <div className="p-4 bg-red-500/5 border border-red-500/10 rounded-xl space-y-3">
                      <div className="flex items-center gap-2 text-red-400">
                        <Shield size={14} />
                        <h4 className="text-[10px] font-bold uppercase tracking-widest">Segurança e Riscos</h4>
                      </div>
                      <ul className="space-y-1">
                        {formData.risks.filter(r => r).map((r, i) => (
                          <li key={i} className="text-xs text-white/50 flex items-start gap-2">
                            <span className="text-red-500/50 mt-1">•</span>
                            {r}
                          </li>
                        ))}
                      </ul>
                    </div>
                  )}

                  {/* Observations */}
                  {formData.observations && (
                    <div className="pt-6 border-t border-white/5">
                      <h4 className="text-[10px] font-bold text-white/30 uppercase tracking-widest mb-2">Observações</h4>
                      <p className="text-xs text-white/30 italic leading-relaxed">{formData.observations}</p>
                    </div>
                  )}
                </div>
              ) : (
                <div className="flex flex-col items-center text-center">
                  <div className="w-16 h-16 bg-white/5 rounded-full flex items-center justify-center mb-6">
                    <FileText size={32} className="text-white/20" />
                  </div>
                  <p className="text-white/30 text-sm">Comece a preencher o formulário <br /> para visualizar o documento.</p>
                </div>
              )}
            </GlassCard>
          </div>
        </div>
      </div>
    </div>
  );
};

export default function App() {
  const [currentPage, setCurrentPage] = useState('landing');
  const [selectedPopId, setSelectedPopId] = useState<string | null>(null);

  // Simple routing logic
  const navigate = (page: string) => {
    if (page.startsWith('detail-')) {
      setSelectedPopId(page.split('-')[1]);
      setCurrentPage('detail');
    } else {
      setCurrentPage(page);
    }
  };

  return (
    <AnimatePresence mode="wait">
      {currentPage === 'landing' && (
        <motion.div key="landing" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}>
          <LandingPage onStart={() => setCurrentPage('dashboard')} />
        </motion.div>
      )}

      {currentPage === 'dashboard' && (
        <motion.div key="dashboard" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}>
          <Dashboard onNavigate={navigate} />
        </motion.div>
      )}

      {currentPage === 'upload' && (
        <motion.div key="upload" initial={{ opacity: 0, scale: 0.95 }} animate={{ opacity: 1, scale: 1 }} exit={{ opacity: 0 }}>
          <UploadScreen onBack={() => setCurrentPage('dashboard')} />
        </motion.div>
      )}

      {currentPage === 'library' && (
        <motion.div key="library" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}>
          <LibraryScreen onNavigate={navigate} />
        </motion.div>
      )}

      {currentPage === 'settings' && (
        <motion.div key="settings" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}>
          <SettingsScreen onNavigate={navigate} />
        </motion.div>
      )}

      {currentPage === 'create' && (
        <motion.div key="create" initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }} exit={{ opacity: 0 }}>
          <CreateScreen onNavigate={navigate} />
        </motion.div>
      )}

      {currentPage === 'presentation' && (
        <motion.div key="presentation" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}>
          <PresentationScreen onNavigate={navigate} />
        </motion.div>
      )}

      {currentPage === 'detail' && (
        <motion.div key="detail" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}>
          <div className="min-h-screen bg-[#050505] p-10">
             <div className="max-w-4xl mx-auto">
                <div className="flex justify-between items-center mb-10">
                  <button onClick={() => setCurrentPage('dashboard')} className="flex items-center gap-2 text-white/40 hover:text-white transition-colors">
                    <ChevronRight size={20} className="rotate-180" /> Voltar
                  </button>
                  <div className="flex gap-3">
                    <Button variant="outline"><Download size={18} /> PDF</Button>
                    <Button variant="outline"><Share2 size={18} /> Compartilhar</Button>
                    <Button><Sparkles size={18} /> NotebookLM</Button>
                  </div>
                </div>

                <GlassCard className="p-12">
                   <div className="flex justify-between items-start mb-8">
                      <div>
                        <span className="text-xs font-bold text-blue-400 uppercase tracking-widest mb-2 block">Procedimento Operacional Padrão</span>
                        <h1 className="text-4xl font-bold mb-2">{MOCK_POPS.find(p => p.id === selectedPopId)?.title}</h1>
                        <p className="text-white/40">{MOCK_POPS.find(p => p.id === selectedPopId)?.area}</p>
                      </div>
                      <div className="text-right">
                        <p className="text-xs text-white/30 uppercase tracking-widest">Versão</p>
                        <p className="text-xl font-bold">{MOCK_POPS.find(p => p.id === selectedPopId)?.version}</p>
                      </div>
                   </div>

                   <div className="grid grid-cols-2 gap-8 mb-12 py-8 border-y border-white/5">
                      <div>
                        <h4 className="text-xs font-bold text-white/40 uppercase tracking-widest mb-2">Objetivo</h4>
                        <p className="text-sm text-white/70 leading-relaxed">{MOCK_POPS.find(p => p.id === selectedPopId)?.objective}</p>
                      </div>
                      <div>
                        <h4 className="text-xs font-bold text-white/40 uppercase tracking-widest mb-2">Responsável</h4>
                        <p className="text-sm text-white/70">{MOCK_POPS.find(p => p.id === selectedPopId)?.responsible}</p>
                      </div>
                   </div>

                   <div className="space-y-8">
                      <h4 className="text-xl font-bold">Etapas do Processo</h4>
                      {MOCK_POPS.find(p => p.id === selectedPopId)?.steps.map((step, i) => (
                        <div key={i} className="flex gap-6">
                           <div className="w-8 h-8 rounded-full bg-blue-600/20 text-blue-400 flex items-center justify-center font-bold flex-shrink-0">
                             {i + 1}
                           </div>
                           <div>
                             <h5 className="font-bold mb-1">{step.title}</h5>
                             <p className="text-sm text-white/50">{step.description}</p>
                           </div>
                        </div>
                      ))}
                   </div>

                   <div className="mt-12 p-6 bg-red-500/5 border border-red-500/10 rounded-2xl">
                      <div className="flex items-center gap-2 mb-4 text-red-400">
                        <AlertCircle size={18} />
                        <h4 className="text-sm font-bold uppercase tracking-widest">Riscos Identificados</h4>
                      </div>
                      <ul className="list-disc list-inside text-sm text-white/50 space-y-1">
                        {MOCK_POPS.find(p => p.id === selectedPopId)?.risks.map((risk, i) => (
                          <li key={i}>{risk}</li>
                        ))}
                      </ul>
                   </div>
                </GlassCard>
             </div>
          </div>
        </motion.div>
      )}
    </AnimatePresence>
  );
}
