package com.sulake.habbo.avatar.structure.figure
{
   import com.sulake.core.utils._SafeCls_58;
   import flash.utils.Dictionary;
   
   public class SetType implements ISetType
   {
      
      private var _SafeStr_7109:_SafeCls_58;
      
      private var _SafeStr_2391:String;
      
      private var _SafeStr_10044:int;
      
      private var _SafeStr_7411:Dictionary;
      
      public function SetType(param1:XML)
      {
         super();
         _SafeStr_2391 = String(param1.@type);
         _SafeStr_10044 = parseInt(param1.@paletteid);
         _SafeStr_7411 = new Dictionary();
         _SafeStr_7411["F"] = [];
         _SafeStr_7411["M"] = [];
         _SafeStr_7411["F"][0] = Boolean(parseInt(param1.@mand_f_0));
         _SafeStr_7411["F"][1] = Boolean(parseInt(param1.@mand_f_1));
         _SafeStr_7411["M"][0] = Boolean(parseInt(param1.@mand_m_0));
         _SafeStr_7411["M"][1] = Boolean(parseInt(param1.@mand_m_1));
         _SafeStr_7109 = new _SafeCls_58();
         append(param1);
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _SafeStr_7109.getValues())
         {
            _loc1_.dispose();
         }
         _SafeStr_7109.dispose();
         _SafeStr_7109 = null;
      }
      
      public function cleanUp(param1:XML) : void
      {
         var _loc3_:String = null;
         var _loc2_:FigurePartSet = null;
         for each(var _loc4_ in param1["set"])
         {
            _loc3_ = String(_loc4_.@id);
            _loc2_ = _SafeStr_7109.getValue(_loc3_);
            if(_loc2_ != null)
            {
               _loc2_.dispose();
               _SafeStr_7109.remove(_loc3_);
            }
         }
      }
      
      public function append(param1:XML) : void
      {
         for each(var _loc2_ in param1["set"])
         {
            _SafeStr_7109.add(String(_loc2_.@id),new FigurePartSet(_loc2_,_SafeStr_2391));
         }
      }
      
      public function getDefaultPartSet(param1:String) : _SafeCls_6039
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_6039 = null;
         var _loc3_:Array = _SafeStr_7109.getKeys();
         _loc4_ = _loc3_.length - 1;
         while(_loc4_ >= 0)
         {
            _loc2_ = _SafeStr_7109.getValue(_loc3_[_loc4_]);
            if(_loc2_ && _loc2_.clubLevel == 0 && (_loc2_.gender == param1 || _loc2_.gender == "U"))
            {
               return _loc2_;
            }
            _loc4_--;
         }
         return null;
      }
      
      public function getPartSet(param1:int) : _SafeCls_6039
      {
         return _SafeStr_7109.getValue(String(param1));
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get paletteID() : int
      {
         return _SafeStr_10044;
      }
      
      public function isMandatory(param1:String, param2:int) : Boolean
      {
         return _SafeStr_7411[param1.toUpperCase()][Math.min(param2,1)];
      }
      
      public function optionalFromClubLevel(param1:String) : int
      {
         var _loc2_:Array = _SafeStr_7411[param1.toUpperCase()];
         return _loc2_.indexOf(false);
      }
      
      public function get partSets() : _SafeCls_58
      {
         return _SafeStr_7109;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6039 = "_-BW"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_7109 = "_-1"
 * @identifier _SafeStr_7411 = "_-41U"
 * @identifier _SafeStr_10044 = "_-n1q"
 */
