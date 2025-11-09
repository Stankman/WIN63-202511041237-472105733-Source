package com.sulake.habbo.catalog.navigation
{
   import _SafePkg_168._SafeCls_1668;
   
   public class CatalogNode implements _SafeCls_6031
   {
      
      private static const ICON_PREFIX:String = "icon_";
      
      private var _depth:int = 0;
      
      private var _localization:String = "";
      
      private var _SafeStr_2521:int = -1;
      
      private var _pageName:String = "";
      
      private var _SafeStr_9315:int = 0;
      
      private var _children:Vector.<_SafeCls_6031>;
      
      private var _offerIds:Vector.<int>;
      
      private var _navigator:_SafeCls_5957;
      
      private var _parent:_SafeCls_6031;
      
      public function CatalogNode(param1:_SafeCls_5957, param2:_SafeCls_1668, param3:int, param4:_SafeCls_6031)
      {
         super();
         _depth = param3;
         _parent = param4;
         _navigator = param1;
         _localization = param2.localization;
         _SafeStr_2521 = param2.pageId;
         _pageName = param2.pageName;
         _SafeStr_9315 = param2.icon;
         _children = new Vector.<_SafeCls_6031>(0);
         _offerIds = param2.offerIds;
      }
      
      public function get isOpen() : Boolean
      {
         return false;
      }
      
      public function get depth() : int
      {
         return _depth;
      }
      
      public function get isBranch() : Boolean
      {
         return _children.length > 0;
      }
      
      public function get isLeaf() : Boolean
      {
         return _children.length == 0;
      }
      
      public function get visible() : Boolean
      {
         return false;
      }
      
      public function get localization() : String
      {
         return _localization;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_2521;
      }
      
      public function get pageName() : String
      {
         return _pageName;
      }
      
      public function get children() : Vector.<_SafeCls_6031>
      {
         return _children;
      }
      
      public function get offerIds() : Vector.<int>
      {
         return _offerIds;
      }
      
      public function get navigator() : _SafeCls_5957
      {
         return _navigator;
      }
      
      public function get parent() : _SafeCls_6031
      {
         return _parent;
      }
      
      public function set parent(param1:_SafeCls_6031) : void
      {
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _children)
         {
            _loc1_.dispose();
         }
         _children = null;
         _offerIds = null;
         _navigator = null;
         _parent = null;
         _pageName = "";
         _localization = "";
      }
      
      public function addChild(param1:_SafeCls_6031) : void
      {
         if(param1 == null)
         {
            return;
         }
         _children.push(param1);
      }
      
      public function activate() : void
      {
      }
      
      public function deactivate() : void
      {
      }
      
      public function open() : void
      {
      }
      
      public function close() : void
      {
      }
      
      public function get iconName() : String
      {
         if(_SafeStr_9315 < 1)
         {
            return "";
         }
         return "icon_" + _SafeStr_9315.toString();
      }
      
      public function get offsetV() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1668 = "_-n1J"
 * @identifier _SafeCls_5957 = "_-Z1B"
 * @identifier _SafeCls_6031 = "_-Cr"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafeStr_2521 = "_-72p"
 * @identifier _SafeStr_9315 = "_-mi"
 */
