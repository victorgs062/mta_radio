# 📌 Radio Comunicador (MTA:SA)

Sistema de **Rádio Comunicador** para **Multi Theft Auto (MTA:SA)** com interface DX animada, controle de frequência, integração com inventário e animação.  

## 🚀 Funcionalidades
- Painel DX animado
- Sistema de frequência personalizada
- Animação ao falar (push-to-talk)
- Sons de ativação/desativação
- Integração opcional com inventário
- Reset automático ao morrer ou sair

---

## ⚙️ Instalação

1. Copie a pasta **mta_radio** para `server/mods/deathmatch/resources/`.  

2. Certifique-se de adicionar o resource ao `mtaserver.conf`:
```xml
<resource src="mta_radio" startup="1" protected="0" />
```

## ⚙️ Configuração

Toda a configuração do sistema está centralizada no arquivo:
`config.lua`
```xml
config = {
	['open command'] = true, -- Permite abrir via comando
	['open bind'] = true, -- Permite abrir via tecla
	['open inventory'] = true, -- Exige item no inventário

	['bind'] = "F9", -- Tecla para abrir o rádio
	['command'] = "radio", -- Comando para abrir o rádio
};
```