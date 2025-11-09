package com.sulake.habbo.room.object.data
{
   import com.sulake.habbo.room.IStuffData;
   
   public class _SafeCls_2019
   {
      
      public function _SafeCls_2019()
      {
         super();
      }
      
      public static function getStuffDataWrapperForType(param1:int) : IStuffData
      {
         var _loc3_:* = param1 & 0xFF;
         var _loc2_:IStuffData = null;
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new _SafeCls_2044() as IStuffData;
               break;
            case 1:
               _loc2_ = new MapStuffData() as IStuffData;
               break;
            case 2:
               _loc2_ = new StringArrayStuffData() as IStuffData;
               break;
            case 3:
               _loc2_ = new _SafeCls_2121() as IStuffData;
               break;
            case 4:
               _loc2_ = new EmptyStuffData() as IStuffData;
               break;
            case 5:
               _loc2_ = new _SafeCls_2098() as IStuffData;
               break;
            case 6:
               _loc2_ = new _SafeCls_2109() as IStuffData;
               break;
            case 7:
               _loc2_ = new _SafeCls_2113() as IStuffData;
         }
         if(_loc2_ != null)
         {
            _loc2_.flags = param1 & 0xFF00;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2019 = "_-dt"
 * @identifier _SafeCls_2044 = "_-K1o"
 * @identifier _SafeCls_2098 = "_-41v"
 * @identifier _SafeCls_2109 = "_-kd"
 * @identifier _SafeCls_2113 = "_-fe"
 * @identifier _SafeCls_2121 = "_-O10"
 */
