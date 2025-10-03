<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('gasto', function (Blueprint $table) {
            $table->id('ID_GST');
            $table->integer('MON_GST');
            $table->string('CPT_GST', 250)->nullable();
            $table->integer('NUM_MES_GST');
            $table->string('LIT_MES_GST',30);
            $table->integer('GES_GST');
            $table->date('FEC_GST');
            $table->time('HOR_GST');
            $table->foreignId('ID_TG')->nullable();
            $table->foreignId('ID_USU');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('gasto');
    }
};
