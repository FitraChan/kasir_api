<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ProdukGudangModel extends Model
{
    use HasFactory;

    protected $table = 'produk_gudang';

    protected $fillable = [
        'kode_item',
        'kode_barcode',
        'nama_item',
        'jenis',
        'merek',
        'satuan',
        'harga_pokok',
        'harga_jual',
        'stok',
        'stok_min',
        'tipe',
        'serial',
        'rak',
        'dept',
        'supplier1',
        'keterangan',
        'poin',
        'komisi_sales',
        'konsinyasi',
        'sistem_hpp',
        'jenis_pajak',
        'pajak_include',
        'opt',
        'kode_referensi',
    ];

    public $timestamps = true;
}