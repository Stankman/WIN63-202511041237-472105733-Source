package com.sulake.room.object
{
   import com.sulake.core.utils._SafeCls_58;
   import flash.utils.Dictionary;
   
   public class RoomObjectModel implements IRoomObjectModelController
   {
      
      private static const MAP_KEYS_PREFIX:String = "ROMC_MAP_KEYS_";
      
      private static const MAP_VALUES_PREFIX:String = "ROMC_MAP_VALUES_";
      
      private var _SafeStr_7273:Dictionary;
      
      private var _SafeStr_7305:Dictionary;
      
      private var _SafeStr_7291:Dictionary;
      
      private var _SafeStr_7345:Dictionary;
      
      private var _SafeStr_8458:Array;
      
      private var _SafeStr_8512:Array;
      
      private var _SafeStr_8602:Array;
      
      private var _SafeStr_8620:Array;
      
      private var _SafeStr_6570:int;
      
      public function RoomObjectModel()
      {
         super();
         _SafeStr_7273 = new Dictionary();
         _SafeStr_7305 = new Dictionary();
         _SafeStr_7291 = new Dictionary();
         _SafeStr_7345 = new Dictionary();
         _SafeStr_8458 = [];
         _SafeStr_8512 = [];
         _SafeStr_8602 = [];
         _SafeStr_8620 = [];
         _SafeStr_6570 = 0;
      }
      
      public function dispose() : void
      {
         var _loc1_:String = null;
         if(_SafeStr_7273 != null)
         {
            for(_loc1_ in _SafeStr_7273)
            {
               delete _SafeStr_7273[_loc1_];
            }
            _SafeStr_7273 = null;
         }
         if(_SafeStr_7305 != null)
         {
            for(_loc1_ in _SafeStr_7305)
            {
               delete _SafeStr_7305[_loc1_];
            }
            _SafeStr_7305 = null;
         }
         if(_SafeStr_7291 != null)
         {
            for(_loc1_ in _SafeStr_7291)
            {
               delete _SafeStr_7291[_loc1_];
            }
            _SafeStr_7291 = null;
         }
         if(_SafeStr_7345 != null)
         {
            for(_loc1_ in _SafeStr_7345)
            {
               delete _SafeStr_7345[_loc1_];
            }
            _SafeStr_7345 = null;
         }
         _SafeStr_8512 = [];
         _SafeStr_8458 = [];
         _SafeStr_8620 = [];
         _SafeStr_8602 = [];
      }
      
      public function hasNumber(param1:String) : Boolean
      {
         return _SafeStr_7273[param1] != null;
      }
      
      public function hasNumberArray(param1:String) : Boolean
      {
         return _SafeStr_7291[param1] != null;
      }
      
      public function hasString(param1:String) : Boolean
      {
         return _SafeStr_7305[param1] != null;
      }
      
      public function hasStringArray(param1:String) : Boolean
      {
         return _SafeStr_7345[param1] != null;
      }
      
      public function getNumber(param1:String) : Number
      {
         return _SafeStr_7273[param1];
      }
      
      public function getString(param1:String) : String
      {
         return _SafeStr_7305[param1];
      }
      
      public function getNumberArray(param1:String) : Array
      {
         var _loc2_:Array = _SafeStr_7291[param1];
         if(_loc2_ != null)
         {
            _loc2_ = _loc2_.slice();
         }
         return _loc2_;
      }
      
      public function getStringArray(param1:String) : Array
      {
         var _loc2_:Array = _SafeStr_7345[param1];
         if(_loc2_ != null)
         {
            _loc2_ = _loc2_.slice();
         }
         return _loc2_;
      }
      
      public function getStringToStringMap(param1:String) : _SafeCls_58
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_58 = new _SafeCls_58();
         var _loc2_:Array = getStringArray("ROMC_MAP_KEYS_" + param1);
         var _loc3_:Array = getStringArray("ROMC_MAP_VALUES_" + param1);
         if(_loc2_ != null && _loc3_ != null && _loc2_.length == _loc3_.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_.add(_loc2_[_loc4_],_loc3_[_loc4_]);
               _loc4_++;
            }
         }
         return _loc5_;
      }
      
      public function setNumber(param1:String, param2:Number, param3:Boolean = false) : void
      {
         if(_SafeStr_8458.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_8458.push(param1);
         }
         if(_SafeStr_7273[param1] != param2)
         {
            _SafeStr_7273[param1] = param2;
            _SafeStr_6570 = _SafeStr_6570 + 1;
         }
      }
      
      public function setString(param1:String, param2:String, param3:Boolean = false) : void
      {
         if(_SafeStr_8512.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_8512.push(param1);
         }
         if(_SafeStr_7305[param1] != param2)
         {
            _SafeStr_7305[param1] = param2;
            _SafeStr_6570 = _SafeStr_6570 + 1;
         }
      }
      
      public function setNumberArray(param1:String, param2:Array, param3:Boolean = false) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(_SafeStr_8602.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_8602.push(param1);
         }
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            if(param2[_loc7_] is Number)
            {
               _loc6_.push(param2[_loc7_]);
            }
            _loc7_++;
         }
         var _loc5_:Array = _SafeStr_7291[param1];
         var _loc4_:Boolean = true;
         if(_loc5_ != null && _loc5_.length == _loc6_.length)
         {
            _loc7_ = _loc6_.length - 1;
            while(_loc7_ >= 0)
            {
               if(_loc6_[_loc7_] as Number != _loc5_[_loc7_] as Number)
               {
                  _loc4_ = false;
                  break;
               }
               _loc7_--;
            }
         }
         else
         {
            _loc4_ = false;
         }
         if(_loc4_)
         {
            return;
         }
         _SafeStr_7291[param1] = _loc6_;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function setStringArray(param1:String, param2:Array, param3:Boolean = false) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(_SafeStr_8620.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_8620.push(param1);
         }
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            if(param2[_loc7_] is String)
            {
               _loc6_.push(param2[_loc7_]);
            }
            _loc7_++;
         }
         var _loc5_:Array = _SafeStr_7345[param1];
         var _loc4_:Boolean = true;
         if(_loc5_ != null && _loc5_.length == _loc6_.length)
         {
            _loc7_ = _loc6_.length - 1;
            while(_loc7_ >= 0)
            {
               if(_loc6_[_loc7_] as String != _loc5_[_loc7_] as String)
               {
                  _loc4_ = false;
                  break;
               }
               _loc7_--;
            }
         }
         else
         {
            _loc4_ = false;
         }
         if(_loc4_)
         {
            return;
         }
         _SafeStr_7345[param1] = _loc6_;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function setStringToStringMap(param1:String, param2:_SafeCls_58, param3:Boolean = false) : void
      {
         if(param2 == null)
         {
            return;
         }
         setStringArray("ROMC_MAP_KEYS_" + param1,param2.getKeys(),param3);
         setStringArray("ROMC_MAP_VALUES_" + param1,param2.getValues(),param3);
      }
      
      public function getUpdateID() : int
      {
         return _SafeStr_6570;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_6570 = "_-l1w"
 * @identifier _SafeStr_7273 = "_-U1k"
 * @identifier _SafeStr_7291 = "_-v13"
 * @identifier _SafeStr_7305 = "_-wY"
 * @identifier _SafeStr_7345 = "_-C15"
 * @identifier _SafeStr_8458 = "_-21y"
 * @identifier _SafeStr_8512 = "_-VZ"
 * @identifier _SafeStr_8602 = "_-01c"
 * @identifier _SafeStr_8620 = "_-1o"
 */
