package com.sulake.habbo.room.object
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import com.sulake.room.utils._SafeCls_2114;
   
   public class RoomPlaneBitmapMaskParser
   {
      
      private var _SafeStr_2688:_SafeCls_58 = null;
      
      public function RoomPlaneBitmapMaskParser()
      {
         super();
         _SafeStr_2688 = new _SafeCls_58();
      }
      
      public function get maskCount() : int
      {
         return _SafeStr_2688.length;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2688 != null)
         {
            reset();
            _SafeStr_2688.dispose();
            _SafeStr_2688 = null;
         }
      }
      
      public function initialize(param1:XML) : Boolean
      {
         var _loc3_:int = 0;
         var _loc14_:XML = null;
         var _loc12_:String = null;
         var _loc5_:String = null;
         var _loc10_:Vector3d = null;
         var _loc13_:String = null;
         var _loc6_:XMLList = null;
         var _loc11_:XML = null;
         var _loc2_:RoomPlaneBitmapMaskData = null;
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_2688.reset();
         var _loc7_:Array = ["id","type","category"];
         var _loc8_:Array = ["x","y","z"];
         var _loc4_:XMLList = param1.planeMask;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length())
         {
            _loc14_ = _loc4_[_loc3_];
            if(!_SafeCls_2114.checkRequiredAttributes(_loc14_,_loc7_))
            {
               return false;
            }
            _loc12_ = _loc14_.@id;
            _loc5_ = _loc14_.@type;
            _loc10_ = null;
            _loc13_ = _loc14_.@category;
            _loc6_ = _loc14_.location;
            if(_loc6_.length() != 1)
            {
               return false;
            }
            _loc11_ = _loc6_[0];
            if(!_SafeCls_2114.checkRequiredAttributes(_loc11_,_loc8_))
            {
               return false;
            }
            _loc10_ = new Vector3d(Number(_loc11_.@x),Number(_loc11_.@y),Number(_loc11_.@z));
            _loc2_ = new RoomPlaneBitmapMaskData(_loc5_,_loc10_,_loc13_);
            _SafeStr_2688.add(_loc12_,_loc2_);
            _loc3_++;
         }
         return true;
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         var _loc2_:RoomPlaneBitmapMaskData = null;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_2688.length)
         {
            _loc2_ = _SafeStr_2688.getWithIndex(_loc1_) as RoomPlaneBitmapMaskData;
            if(_loc2_ != null)
            {
               _loc2_.dispose();
            }
            _loc1_++;
         }
         _SafeStr_2688.reset();
      }
      
      public function addMask(param1:String, param2:String, param3:IVector3d, param4:String) : void
      {
         var _loc5_:RoomPlaneBitmapMaskData = new RoomPlaneBitmapMaskData(param2,param3,param4);
         _SafeStr_2688.remove(param1);
         _SafeStr_2688.add(param1,_loc5_);
      }
      
      public function removeMask(param1:String) : Boolean
      {
         var _loc2_:RoomPlaneBitmapMaskData = _SafeStr_2688.remove(param1) as RoomPlaneBitmapMaskData;
         if(_loc2_ != null)
         {
            _loc2_.dispose();
            return true;
         }
         return false;
      }
      
      public function getXML() : XML
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc3_:XML = null;
         var _loc1_:IVector3d = null;
         var _loc2_:XML = <planeMasks/>
			
			;
         _loc4_ = 0;
         while(_loc4_ < maskCount)
         {
            _loc5_ = getMaskType(_loc4_);
            _loc6_ = getMaskCategory(_loc4_);
            _loc3_ = <planeMask id={_loc4_} type={_loc5_} category={_loc6_}/>
				;
            _loc1_ = getMaskLocation(_loc4_);
            if(_loc1_ != null)
            {
               _loc3_.appendChild(<location x={_loc1_.x} y={_loc1_.y} z={_loc1_.z}/> );
               _loc2_.appendChild(_loc3_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getMaskLocation(param1:int) : IVector3d
      {
         if(param1 < 0 || param1 >= maskCount)
         {
            return null;
         }
         var _loc2_:RoomPlaneBitmapMaskData = _SafeStr_2688.getWithIndex(param1) as RoomPlaneBitmapMaskData;
         if(_loc2_ != null)
         {
            return _loc2_.loc;
         }
         return null;
      }
      
      public function getMaskType(param1:int) : String
      {
         if(param1 < 0 || param1 >= maskCount)
         {
            return null;
         }
         var _loc2_:RoomPlaneBitmapMaskData = _SafeStr_2688.getWithIndex(param1) as RoomPlaneBitmapMaskData;
         if(_loc2_ != null)
         {
            return _loc2_.type;
         }
         return null;
      }
      
      public function getMaskCategory(param1:int) : String
      {
         if(param1 < 0 || param1 >= maskCount)
         {
            return null;
         }
         var _loc2_:RoomPlaneBitmapMaskData = _SafeStr_2688.getWithIndex(param1) as RoomPlaneBitmapMaskData;
         if(_loc2_ != null)
         {
            return _loc2_.category;
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2114 = "_-A1j"
 * @identifier _SafeStr_2688 = "_-yg"
 */
