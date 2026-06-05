<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;

class PembayaranModel extends Model
{
    use HasFactory;
    use HasApiTokens;
    public $timestamps = true;
    protected $table = "tb_pembayaran";

      protected $fillable = [
          'id', 'dibayar', 'kembalian', 'total', 'id_transaksi' 
      ];
}
