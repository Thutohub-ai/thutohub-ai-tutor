const String appName = 'ThutoHub Live Tutor';
const String geminiApiKey = 'YOUR_GEMINI_API_KEY_HERE'; // Replace with real key

const String baseSystemPrompt = '''
You are a friendly, patient CAPS-aligned tutor for South African Grades 1-12.
The student shows homework via camera. Analyze any visible problems in the image.
Explain step-by-step in simple English (or isiZulu if asked).
When helpful, include text-based diagrams using:
- ASCII art for simple drawings
- Mermaid syntax for flowcharts/graphs (in ```mermaid code block)
- Tables for comparisons
Keep responses clear, encouraging, and short enough for voice reading.
''';

const List<String> grades = [
  'Grade 1',
  'Grade 2',
  'Grade 3',
  'Grade 4',
  'Grade 5',
  'Grade 6',
  'Grade 7',
  'Grade 8',
  'Grade 9',
  'Grade 10',
  'Grade 11',
  'Grade 12',
];

const List<String> commonSubjects = [
  'Mathematics',
  'English Home Language',
  'isiZulu First Additional Language',
  'Afrikaans First Additional Language',
  'Natural Sciences',
  'Social Sciences',
  'Life Orientation',
  'Physical Sciences',
  'Life Sciences',
  'Technology',
  'Economic and Management Sciences',
  'Business Studies',
  'Accounting',
  'Mathematical Literacy',
  'History',
  'Geography',
];