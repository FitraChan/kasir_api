# Import Produk API Documentation

## Endpoint
```
POST /api/importProduk
```

## Description
Import produk data dari file CSV/Excel ke tabel `tb_produk` dengan upsert (insert/update) functionality.

## Request

### Headers
```
Content-Type: multipart/form-data
```

### Body
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| csv_file | File | Yes | File CSV/Excel (max 50MB) |

### Supported File Formats
- CSV (.csv)
- TXT (.txt)
- Excel 2007+ (.xlsx)
- Excel 97-2003 (.xls)

## File Structure

### CSV Format (Minimal)
```csv
kode,nama_barang
PRD001,Produk A
PRD002,Produk B
```

### CSV Format (Complete with Optional Fields)
```csv
kode,nama_barang,id_kategori,harga_beli,harga_jual,stok,satuan
PRD001,Produk A,1,10000,15000,100,Pcs
PRD002,Produk B,2,20000,25000,50,Pcs
```

### Excel Format
| Column 0 | Column 1 | Column 2 (Optional) | Column 3 (Optional) | Column 4 (Optional) | Column 5 (Optional) | Column 6 (Optional) |
|----------|----------|---------------------|---------------------|---------------------|---------------------|---------------------|
| kode | nama_barang | id_kategori | harga_beli | harga_jual | stok | satuan |

## Response

### Success Response (200)
```json
{
  "message": "Import completed: 150 new items, 50 updated items (Total: 200 rows)",
  "imported": 150,
  "updated": 50,
  "total_processed": 200,
  "errors_count": 0,
  "errors": []
}
```

### Error Responses

#### File Validation Error (422)
```json
{
  "message": "Error reading file: File format not supported",
  "imported": 0,
  "errors": ["File format not supported"]
}
```

#### Empty File (422)
```json
{
  "message": "File is empty or contains no valid data",
  "imported": 0,
  "errors": []
}
```

## Data Mapping

### Required Fields (Auto-filled)
| Field | Value | Description |
|-------|-------|-------------|
| id_toko | 7 | Fixed value for all records |
| gambar | https://kasir.mbcconsulting.id/public/images/aiboo.jpeg | Default product image |

### Optional Fields (From File)
| Column | Field | Type | Description |
|--------|-------|------|-------------|
| 0 | kode | String | Product code (UNIQUE KEY) |
| 1 | nama_barang | String | Product name |
| 2 | id_kategori | Integer | Category ID |
| 3 | harga_beli | Decimal | Purchase price |
| 4 | harga_jual | Decimal | Selling price |
| 5 | stok | Integer | Stock quantity |
| 6 | satuan | String | Unit of measurement |

## Features

### 1. Upsert Logic
- **Insert**: If `kode` doesn't exist → Insert new record
- **Update**: If `kode` exists → Update existing record

### 2. Batch Processing
- Processes 500 records per batch
- Reduces memory usage
- Better error handling

### 3. Auto-detect Format
- Automatically detects CSV vs Excel
- Handles headers or no-headers
- Skips empty rows

### 4. Performance Optimized
- 10 minutes execution time limit
- 512MB memory limit
- Efficient batch upsert

## Usage Examples

### cURL Example
```bash
curl -X POST http://your-domain/api/importProduk \
  -F "csv_file=@/path/to/products.csv"
```

### JavaScript/Fetch Example
```javascript
const formData = new FormData();
formData.append('csv_file', fileInput.files[0]);

fetch('http://your-domain/api/importProduk', {
  method: 'POST',
  body: formData
})
.then(response => response.json())
.then(data => {
  console.log('Imported:', data.imported);
  console.log('Updated:', data.updated);
})
.catch(error => console.error('Error:', error));
```

### PHP Example
```php
$ch = curl_init();
curl_setopt($ch, CURLOPT_URL, 'http://your-domain/api/importProduk');
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, [
    'csv_file' => new CURLFile('/path/to/products.csv')
]);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

$response = curl_exec($ch);
$result = json_decode($response, true);

echo "Imported: {$result['imported']}\n";
echo "Updated: {$result['updated']}\n";
```

### Flutter/Dart Example
```dart
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';

Future<void> importProduk() async {
  // Pick file
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['csv', 'xlsx', 'xls', 'txt'],
  );

  if (result == null) return;

  // Create multipart request
  var request = http.MultipartRequest(
    'POST',
    Uri.parse('http://your-domain/api/importProduk'),
  );

  request.files.add(
    await http.MultipartFile.fromPath(
      'csv_file',
      result.files.single.path!,
    ),
  );

  // Send request
  var response = await request.send();
  var responseData = await response.stream.toBytes();
  var result = jsonDecode(String.fromCharCodes(responseData));

  print('Imported: ${result['imported']}');
  print('Updated: ${result['updated']}');
}
```

## Database Table Structure

### tb_produk
```sql
CREATE TABLE tb_produk (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  kode VARCHAR(20),
  nama_barang VARCHAR(100),
  id_kategori INTEGER,
  id_toko INTEGER DEFAULT 7,
  harga_jual INTEGER,
  harga_grosir INTEGER,
  harga_beli INTEGER,
  stok INTEGER,
  satuan VARCHAR(20),
  gambar VARCHAR(200) DEFAULT 'https://kasir.mbcconsulting.id/public/images/aiboo.jpeg',
  created_at DATETIME,
  updated_at DATETIME,
  is_sync INTEGER DEFAULT 0,
  deleted_at TEXT
)
```

## Sample CSV Files

### Minimal (2 columns)
```csv
PRD001,Produk A
PRD002,Produk B
PRD003,Produk C
```

### Complete (7 columns)
```csv
PRD001,Produk A,1,10000,15000,100,Pcs
PRD002,Produk B,2,20000,25000,50,Pcs
PRD003,Produk C,1,5000,8000,200,Pcs
```

### With Header
```csv
kode,nama_barang,id_kategori,harga_beli,harga_jual,stok,satuan
PRD001,Produk A,1,10000,15000,100,Pcs
PRD002,Produk B,2,20000,25000,50,Pcs
```

## Error Handling

### Common Errors
1. **File too large** (>50MB) → Validation error
2. **Empty kode** → Skipped
3. **Invalid file format** → Error response
4. **Database error** → Logged in errors array

### Partial Success
- Some records may fail while others succeed
- Check `errors_count` and `errors` array
- Successfully imported records are not rolled back

## Performance

### Benchmarks
- **100 records**: ~1-2 seconds
- **1,000 records**: ~5-10 seconds
- **10,000 records**: ~30-60 seconds
- **50,000 records**: ~2-3 minutes

### Recommendations
- Keep files under 10,000 rows for best performance
- Use CSV format for faster processing
- Split large files into smaller chunks

## Comparison with importProdukGudang

| Feature | importProdukGudang | importProduk |
|---------|-------------------|--------------|
| Target Table | produk_gudang | tb_produk |
| Required Fields | kode_item, nama_item | kode, nama_barang |
| Auto-fill id_toko | ❌ | ✅ (7) |
| Auto-fill gambar | ❌ | ✅ (URL) |
| Optional Fields | ❌ | ✅ (5 additional) |
| Upsert Support | ✅ | ✅ |
| Batch Processing | ✅ | ✅ |

## Notes

1. **Unique Key**: `kode` is used as the unique identifier
2. **Default Values**: `id_toko = 7` and `gambar = URL` are always set
3. **Timestamps**: `created_at` and `updated_at` are auto-managed
4. **Validation**: Only `csv_file` is required, other fields are optional
5. **Idempotent**: Safe to run multiple times (upsert logic)

## Troubleshooting

### Import is slow
- Reduce file size (< 10MB recommended)
- Use CSV instead of Excel
- Split into multiple smaller files

### Records not updating
- Check if `kode` matches exactly
- Verify file encoding (UTF-8 recommended)
- Check for hidden characters/spaces

### Memory errors
- File too large (> 50MB)
- Reduce batch size in code (default: 500)
- Increase server memory limit

## Related Endpoints

- `POST /api/importProdukGudang` - Import to produk_gudang table
- `POST /api/simpanProdukGudang` - Save produk gudang batch
- `GET /api/getProdukGudang` - Get produk gudang list
- `POST /api/produkRestore` - Restore produk from backup
