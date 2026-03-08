#!/usr/bin/env python3
"""Extract text from DOCX file for quiz creation"""

try:
    from docx import Document
    import json
    import sys
    
    def extract_docx_content(docx_path):
        """Extract all text content from DOCX file"""
        doc = Document(docx_path)
        
        content = {
            'paragraphs': [],
            'tables': [],
            'full_text': ''
        }
        
        # Extract paragraphs
        for para in doc.paragraphs:
            if para.text.strip():
                content['paragraphs'].append(para.text.strip())
                content['full_text'] += para.text.strip() + '\n'
        
        # Extract tables
        for table_idx, table in enumerate(doc.tables):
            table_data = []
            for row in table.rows:
                row_data = [cell.text.strip() for cell in row.cells]
                table_data.append(row_data)
            content['tables'].append({
                'index': table_idx,
                'data': table_data
            })
        
        return content
    
    if __name__ == '__main__':
        docx_file = 'REACTOR Training Module.docx'
        
        try:
            print(f"Extracting content from {docx_file}...")
            content = extract_docx_content(docx_file)
            
            # Save to text file
            with open('training_module_content.txt', 'w', encoding='utf-8') as f:
                f.write(content['full_text'])
            
            # Save structured data to JSON
            with open('training_module_content.json', 'w', encoding='utf-8') as f:
                json.dump(content, f, indent=2, ensure_ascii=False)
            
            print(f"✓ Extracted {len(content['paragraphs'])} paragraphs")
            print(f"✓ Extracted {len(content['tables'])} tables")
            print(f"✓ Saved to training_module_content.txt and training_module_content.json")
            
        except FileNotFoundError:
            print(f"Error: {docx_file} not found in current directory")
            sys.exit(1)
        except Exception as e:
            print(f"Error: {e}")
            sys.exit(1)

except ImportError:
    print("python-docx library not installed. Installing...")
    import subprocess
    import sys
    subprocess.check_call([sys.executable, "-m", "pip", "install", "python-docx"])
    print("Please run this script again.")
    sys.exit(1)
