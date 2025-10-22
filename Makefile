# ============================================================================
# Agentic Credit Risk Simulation - Makefile
# ============================================================================

.PHONY: help setup train simulate ui clean test ablation dashboard

# Default target
help:
	@echo "════════════════════════════════════════════════════════════════"
	@echo "  Agentic Credit Risk Simulation"
	@echo "════════════════════════════════════════════════════════════════"
	@echo ""
	@echo "Available targets:"
	@echo "  make setup      - Install dependencies"
	@echo "  make train      - Train model on German Credit dataset"
	@echo "  make simulate   - Run batch simulation"
	@echo "  make ui         - Launch Streamlit dashboard"
	@echo "  make ablation   - Run ablation study"
	@echo "  make dashboard  - Alias for 'make ui'"
	@echo "  make clean      - Remove artifacts"
	@echo "  make test       - Run tests"
	@echo ""

# Install dependencies
setup:
	@echo "📦 Installing dependencies..."
	pip install -r requirements.txt
	@echo "✅ Setup complete!"

# Train model
train:
	@echo "🚂 Training model on German Credit dataset..."
	python -m agentic_creditrisk_sim.models.train_model
	@echo "✅ Model training complete!"

# Run simulation
simulate:
	@echo "🎮 Running simulation..."
	python -m agentic_creditrisk_sim.simulation.run_simulation
	@echo "✅ Simulation complete!"

# Launch UI dashboard
ui:
	@echo "🖥️  Launching Streamlit dashboard..."
	streamlit run agentic_creditrisk_sim/ui/console.py

# Alias for ui
dashboard: ui

# Run ablation study
ablation:
	@echo "🔬 Running ablation study..."
	python -m agentic_creditrisk_sim.ablation
	@echo "✅ Ablation study complete!"

# Clean artifacts
clean:
	@echo "🧹 Cleaning artifacts..."
	rm -rf data/*.csv
	rm -rf models/*.pkl
	rm -rf results/
	rm -rf __pycache__
	rm -rf */__pycache__
	rm -rf */*/__pycache__
	rm -rf .pytest_cache
	rm -rf *.db
	@echo "✅ Clean complete!"

# Run tests
test:
	@echo "🧪 Running tests..."
	pytest tests/ -v
	@echo "✅ Tests complete!"
