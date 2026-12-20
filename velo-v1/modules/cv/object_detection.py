import cv2

class ObjectDetection:
    def __init__(self, model_path=None):
        self.model_path=model_path
        self.model=self.load_model()

    def load_model(self):
        if self.model_path is None:
            return None 
        
        # Model Loading Implementation
        pass

    def test_detection(self, image_path: str = "test/image.png"):
        image=cv2.imread(image_path)

        if image is None:
            raise FileNotFoundError(f"could not load: {image_path}")
        
        # Test detection implementation
        pass