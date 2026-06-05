<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;

class SubDetailTransaksiPembelianModel extends Model
{
     use HasFactory;
    use HasApiTokens;
    public $timestamps = false;
    protected $table = "tb_sub_detail_transaksi_pembelian";

      protected $fillable = [
          'id_transaksi', 'id_sub_transaksi', 'id_barang', 'harga', 'diskon', 'status', 'qty' ,'created_at','id_transaksi_mobile'
      ];

}
