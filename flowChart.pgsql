                ┌─────────────────────────────┐
                │       Raw Dataset            │
                │  (notebook/data/stud.csv)   │
                └─────────────┬──────────────┘
                              │
                              ▼
                ┌─────────────────────────────┐
                │      Data Ingestion          │
                │  (DataIngestion class)      │
                ├─────────────────────────────┤
                │ - Reads CSV                  │
                │ - Creates artifacts folder   │
                │ - Splits train/test          │
                │ - Returns train & test paths │
                └─────────────┬──────────────┘
                              │
                              ▼
                ┌─────────────────────────────┐
                │   Data Transformation       │
                │  (DataTransformation class) │
                ├─────────────────────────────┤
                │ - Define numerical/categorical columns   │
                │ - Pipelines for scaling & encoding       │
                │ - Fit transformer on train & transform   │
                │ - Save preprocessor (preprocessor.pkl)  │
                │ - Returns transformed train/test arrays │
                └─────────────┬──────────────┘
                              │
                              ▼
                ┌─────────────────────────────┐
                │      Model Trainer          │
                │     (ModelTrainer class)    │
                ├─────────────────────────────┤
                │ - Train multiple models      │
                │ - Tune hyperparameters       │
                │ - Evaluate on test data      │
                │ - Pick best model             │
                │ - Save model (model.pkl)    │
                │ - Returns R² score          │
                └─────────────┬──────────────┘
                              │
                              ▼
                ┌─────────────────────────────┐
                │     Prediction Pipeline      │
                │   (PredictPipeline class)    │
                ├─────────────────────────────┤
                │ - Load preprocessor & model  │
                │ - Transform new input        │
                │ - Predict using saved model  │
                │ - Return predicted value     │
                └─────────────┬──────────────┘
                              │
                              ▼
                ┌─────────────────────────────┐
                │        Flask App             │
                │   (app.py)                  │
                ├─────────────────────────────┤
                │ - User inputs data in form  │
                │ - Create CustomData object  │
                │ - Convert to DataFrame      │
                │ - Call PredictPipeline      │
                │ - Show prediction on webpage│
                └─────────────────────────────┘
