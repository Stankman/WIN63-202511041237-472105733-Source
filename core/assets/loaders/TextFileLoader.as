package com.sulake.core.assets.loaders
{
   import com.probertson.utils._SafeCls_910;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   
   public class TextFileLoader extends BinaryFileLoader implements _SafeCls_70
   {
      
      public function TextFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super(param1,param2,param3);
      }
      
      override protected function retry() : Boolean
      {
         if(!_disposed)
         {
            if(++_SafeStr_2163 <= _SafeStr_3487)
            {
               try
               {
                  _SafeStr_2129.close();
               }
               catch(e:Error)
               {
               }
               _SafeStr_2129.load(new URLRequest(_SafeStr_2217 + (_SafeStr_2217.indexOf("?") == -1 ? "?" : "&") + "retry=" + _SafeStr_2163));
               return true;
            }
         }
         return false;
      }
      
      override protected function loadEventHandler(param1:Event) : void
      {
         if(param1.type == "complete")
         {
            unCompress();
         }
         super.loadEventHandler(param1);
      }
      
      private function unCompress() : void
      {
         var _loc2_:ByteArray = null;
         var _loc3_:_SafeCls_910 = null;
         var _loc1_:String = "";
         if(_SafeStr_2129.data is ByteArray)
         {
            _loc2_ = _SafeStr_2129.data as ByteArray;
            if(_loc2_.length == 0)
            {
               _loc1_ = "";
            }
            else
            {
               try
               {
                  _loc3_ = new _SafeCls_910();
                  _loc1_ = _loc3_.uncompressToByteArray(_loc2_).toString();
               }
               catch(error:IllegalOperationError)
               {
                  _loc2_.position = 0;
                  _loc1_ = _loc2_.readUTFBytes(_loc2_.length);
               }
            }
            _loc2_.position = 0;
         }
         else
         {
            _loc1_ = _SafeStr_2129.data as String;
         }
         _SafeStr_2129.data = _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_70 = "_-I1R"
 * @identifier _SafeCls_910 = "_-025"
 * @identifier _SafeStr_2129 = "_-m1Q"
 * @identifier _SafeStr_2163 = "_-q1e"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_3487 = "_-L1K"
 */
