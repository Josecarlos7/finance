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
        Schema::create('ingreso', function (Blueprint $table) {
             $table->id('ID_IGR');
            $table->integer('MON_IGR');
            $table->string('CPT_IGR', 250)->nullable();
            $table->integer('NUM_MES_IGR');
            $table->string('LIT_MES_IGR',30);
            $table->integer('GES_IGR');
            $table->date('FEC_IGR');
            $table->time('HOR_IGR');
            $table->foreignId('ID_TI')->nullable();
            $table->foreignId('ID_USU');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('ingreso');
    }
};
