package com.sulake.habbo.room.utils
{
   import com.sulake.core.utils._SafeCls_58;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5960
   {
      
      private var _SafeStr_2585:int = 0;
      
      private var _SafeStr_7227:_SafeCls_6040 = null;
      
      private var _legacyGeometry:_SafeCls_5990 = null;
      
      private var _SafeStr_7610:_SafeCls_6137 = null;
      
      private var _SafeStr_8131:_SafeCls_5971 = null;
      
      private var _selectedObject:_SafeCls_6033 = null;
      
      private var _placedObject:_SafeCls_6033 = null;
      
      private var _SafeStr_9719:String = null;
      
      private var _SafeStr_7271:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7241:_SafeCls_58 = new _SafeCls_58();
      
      private var _mouseButtonCursorOwners:Array = [];
      
      public function _SafeCls_5960(param1:int)
      {
         super();
         _SafeStr_2585 = param1;
         _legacyGeometry = new _SafeCls_5990();
         _SafeStr_8131 = new _SafeCls_5971();
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get furniStackingHeightMap() : _SafeCls_6040
      {
         return _SafeStr_7227;
      }
      
      public function set furniStackingHeightMap(param1:_SafeCls_6040) : void
      {
         if(_SafeStr_7227 != null)
         {
            _SafeStr_7227.dispose();
         }
         _SafeStr_7227 = param1;
         if(_SafeStr_7610)
         {
            _SafeStr_7610.dispose();
         }
         if(_SafeStr_7227)
         {
            _SafeStr_7610 = new _SafeCls_6137(_SafeStr_7227.width,_SafeStr_7227.height);
         }
      }
      
      public function get legacyGeometry() : _SafeCls_5990
      {
         return _legacyGeometry;
      }
      
      public function get tileObjectMap() : _SafeCls_6137
      {
         return _SafeStr_7610;
      }
      
      public function get roomCamera() : _SafeCls_5971
      {
         return _SafeStr_8131;
      }
      
      public function get worldType() : String
      {
         return _SafeStr_9719;
      }
      
      public function set worldType(param1:String) : void
      {
         _SafeStr_9719 = param1;
      }
      
      public function get selectedObject() : _SafeCls_6033
      {
         return _selectedObject;
      }
      
      public function set selectedObject(param1:_SafeCls_6033) : void
      {
         if(_selectedObject != null)
         {
            _selectedObject.dispose();
         }
         _selectedObject = param1;
      }
      
      public function get placedObject() : _SafeCls_6033
      {
         return _placedObject;
      }
      
      public function set placedObject(param1:_SafeCls_6033) : void
      {
         if(_placedObject != null)
         {
            _placedObject.dispose();
         }
         _placedObject = param1;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7227 != null)
         {
            _SafeStr_7227.dispose();
            _SafeStr_7227 = null;
         }
         if(_legacyGeometry != null)
         {
            _legacyGeometry.dispose();
            _legacyGeometry = null;
         }
         if(_SafeStr_8131 != null)
         {
            _SafeStr_8131.dispose();
            _SafeStr_8131 = null;
         }
         if(_selectedObject != null)
         {
            _selectedObject.dispose();
            _selectedObject = null;
         }
         if(_placedObject != null)
         {
            _placedObject.dispose();
            _placedObject = null;
         }
         if(_SafeStr_7271 != null)
         {
            _SafeStr_7271.dispose();
            _SafeStr_7271 = null;
         }
         if(_SafeStr_7241 != null)
         {
            _SafeStr_7241.dispose();
            _SafeStr_7241 = null;
         }
         if(_SafeStr_7610 != null)
         {
            _SafeStr_7610.dispose();
            _SafeStr_7610 = null;
         }
      }
      
      public function addFurnitureData(param1:_SafeCls_6122) : void
      {
         if(param1 != null)
         {
            _SafeStr_7271.remove(param1.id);
            _SafeStr_7271.add(param1.id,param1);
         }
      }
      
      public function getFurnitureData() : _SafeCls_6122
      {
         if(_SafeStr_7271.length > 0)
         {
            return getFurnitureDataWithId(_SafeStr_7271.getKey(0));
         }
         return null;
      }
      
      public function getFurnitureDataWithId(param1:int) : _SafeCls_6122
      {
         return _SafeStr_7271.remove(param1);
      }
      
      public function addWallItemData(param1:_SafeCls_6122) : void
      {
         if(param1 != null)
         {
            _SafeStr_7241.remove(param1.id);
            _SafeStr_7241.add(param1.id,param1);
         }
      }
      
      public function getWallItemData() : _SafeCls_6122
      {
         if(_SafeStr_7241.length > 0)
         {
            return getWallItemDataWithId(_SafeStr_7241.getKey(0));
         }
         return null;
      }
      
      public function getWallItemDataWithId(param1:int) : _SafeCls_6122
      {
         return _SafeStr_7241.remove(param1);
      }
      
      public function addButtonMouseCursorOwner(param1:String) : Boolean
      {
         var _loc2_:int = int(_mouseButtonCursorOwners.indexOf(param1));
         if(_loc2_ == -1)
         {
            _mouseButtonCursorOwners.push(param1);
            return true;
         }
         return false;
      }
      
      public function removeButtonMouseCursorOwner(param1:String) : Boolean
      {
         var _loc2_:int = int(_mouseButtonCursorOwners.indexOf(param1));
         if(_loc2_ > -1)
         {
            _mouseButtonCursorOwners.splice(_loc2_,1);
            return true;
         }
         return false;
      }
      
      public function hasButtonMouseCursorOwners() : Boolean
      {
         return _mouseButtonCursorOwners.length > 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5960 = "_-H2P"
 * @identifier _SafeCls_5971 = "_-v1o"
 * @identifier _SafeCls_5990 = "_-sy"
 * @identifier _SafeCls_6033 = "_-xR"
 * @identifier _SafeCls_6040 = "_-G12"
 * @identifier _SafeCls_6122 = "_-J1U"
 * @identifier _SafeCls_6137 = "_-D2s"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_7227 = "_-S17"
 * @identifier _SafeStr_7241 = "_-p1R"
 * @identifier _SafeStr_7271 = "_-s1H"
 * @identifier _SafeStr_7610 = "_-W1L"
 * @identifier _SafeStr_8131 = "_-Wm"
 * @identifier _SafeStr_9719 = "_-HB"
 */
