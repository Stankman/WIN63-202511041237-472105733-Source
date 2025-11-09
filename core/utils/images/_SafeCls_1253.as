package com.sulake.core.utils.images
{
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.utils.ByteArray;
   
   public class _SafeCls_1253
   {
      
      private const _SafeStr_4028:uint = 1229472850;
      
      private const PLTE:uint = 1347179589;
      
      private const IDAT:uint = 1229209940;
      
      private const IEND:uint = 1229278788;
      
      private var imgWidth:uint = 0;
      
      private var _SafeStr_2340:uint = 0;
      
      private var bitDepth:uint = 0;
      
      private var _SafeStr_3763:uint = 0;
      
      private var compressionMethod:uint = 0;
      
      private var _SafeStr_3779:uint = 0;
      
      private var interlaceMethod:uint = 0;
      
      private var _SafeStr_2274:Array;
      
      private var input:ByteArray;
      
      private var output:ByteArray;
      
      public function _SafeCls_1253()
      {
         super();
      }
      
      public function decode(param1:ByteArray) : BitmapData
      {
         _SafeStr_2274 = [];
         input = new ByteArray();
         output = new ByteArray();
         input = param1;
         input.position = 0;
         if(!readSignature())
         {
            throw new Error("wrong signature");
         }
         getChunks();
         var _loc3_:int = 0;
         while(0 < _SafeStr_2274.length)
         {
            switch(_SafeStr_2274[0].type)
            {
               case 1229472850:
                  processIHDR(0);
                  break;
               case 1229209940:
                  processIDAT(0);
            }
            _loc3_++;
         }
         var _loc5_:BitmapData = new BitmapData(imgWidth,_SafeStr_2340);
         var _loc4_:BitmapData = new BitmapData(imgWidth,_SafeStr_2340,true,16777215);
         if(output.length > 0 && imgWidth * _SafeStr_2340 * 4 == output.length)
         {
            output.position = 0;
            _loc5_.setPixels(new Rectangle(0,0,imgWidth,_SafeStr_2340),output);
            var _loc2_:Matrix = new Matrix();
            null.scale(-1,-1);
            null.translate(imgWidth,_SafeStr_2340);
            _loc4_.draw(_loc5_,null);
         }
         return _loc4_;
      }
      
      private function processIHDR(param1:uint) : void
      {
         input.position = _SafeStr_2274[param1].position;
         imgWidth = input.readUnsignedInt();
         _SafeStr_2340 = input.readUnsignedInt();
         bitDepth = input.readUnsignedByte();
         _SafeStr_3763 = input.readUnsignedByte();
         compressionMethod = input.readUnsignedByte();
         _SafeStr_3779 = input.readUnsignedByte();
         interlaceMethod = input.readUnsignedByte();
      }
      
      private function processIDAT(param1:uint) : void
      {
         var _loc7_:int = 0;
         var _loc5_:ByteArray = new ByteArray();
         var _loc8_:uint = imgWidth * 4;
         _loc5_.writeBytes(input,_SafeStr_2274[param1].position,_SafeStr_2274[param1].length);
         _loc5_.uncompress();
         _loc7_ = _loc5_.length - 1;
         while(_loc7_ > 0)
         {
            if(_loc7_ % (_loc8_ + 1) != 0)
            {
               var _loc2_:uint = uint(_loc5_[_loc7_]);
               var _loc3_:uint = uint(_loc5_[_loc7_ - 1]);
               var _loc6_:uint = uint(_loc5_[_loc7_ - 2]);
               var _loc4_:uint = uint(_loc5_[_loc7_ - 3]);
               output.writeByte(0);
               output.writeByte(0);
               output.writeByte(0);
               output.writeByte(0);
               _loc7_ -= 3;
            }
            _loc7_--;
         }
      }
      
      private function getChunks() : void
      {
         var _loc2_:uint = 0;
         var _loc1_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:int = int(input.length);
         while(input.position < _loc4_)
         {
            _loc1_ = input.readUnsignedInt();
            _loc3_ = input.readUnsignedInt();
            _loc2_ = input.position;
            input.position += _loc1_;
            input.position += 4;
            _SafeStr_2274.push({
               "position":_loc2_,
               "length":_loc1_,
               "type":_loc3_
            });
         }
      }
      
      private function readSignature() : Boolean
      {
         return input.readUnsignedInt() == 2303741511 && input.readUnsignedInt() == 218765834;
      }
      
      private function fixType(param1:uint) : String
      {
         var _loc2_:String = "";
         var _loc3_:String = param1.toString(16);
         while(_loc3_.length < 8)
         {
            _loc3_ = "0" + _loc3_;
         }
         _loc2_ += String.fromCharCode(parseInt(_loc3_.substr(0,2),16));
         _loc2_ += String.fromCharCode(parseInt(_loc3_.substr(2,2),16));
         _loc2_ += String.fromCharCode(parseInt(_loc3_.substr(4,2),16));
         return _loc2_ + String.fromCharCode(parseInt(_loc3_.substr(6,2),16));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1253 = "_-E1S"
 * @identifier _SafeStr_2274 = "_-T1L"
 * @identifier _SafeStr_2340 = "_-c1X"
 * @identifier _SafeStr_3763 = "_-O1A"
 * @identifier _SafeStr_3779 = "_-g1V"
 * @identifier _SafeStr_4028 = "_-i1E"
 */
