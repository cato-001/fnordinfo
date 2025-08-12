package main

import (
	"fmt"
	"time"

	tea "github.com/charmbracelet/bubbletea"
)

func main() {
	program := tea.NewProgram(AppModel{})
	_, err := program.Run()
	if err != nil {
		fmt.Println("ERROR: ", err)
	}
}

type (
	AppModel struct {
		Trains []Train
	}

	Train struct {
		Name string
		Time time.Time
		FinalStop string
	}
)

func (m AppModel) Init() tea.Cmd {
	return nil
}

func (m AppModel) Update(msg tea.Msg) (tea.Model, tea.Cmd) {
	var cmd tea.Cmd

	switch msg := msg.(type) {
	case tea.KeyMsg:
		switch msg.String() {
		case "q", "ctrl+c":
			cmd = tea.Quit
		}
	}

	return m, cmd
}

func (m AppModel) View() string {
	return "I am alive!"
}
