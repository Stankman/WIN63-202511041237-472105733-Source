package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import flash.events.Event;
   
   public class CatalogViewer implements _SafeCls_6097
   {
      
      private var _catalog:HabboCatalog;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_2607:_SafeCls_6075;
      
      private var _forceRefresh:Boolean;
      
      private var _SafeStr_9167:int;
      
      public function CatalogViewer(param1:HabboCatalog, param2:_SafeCls_5986)
      {
         super();
         _catalog = param1;
         _container = param2;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _catalog.roomEngine;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2607)
         {
            _SafeStr_2607.dispose();
            _SafeStr_2607 = null;
         }
         _catalog = null;
         _container = null;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function showCatalogPage(param1:int, param2:String, param3:_SafeCls_6060, param4:Vector.<_SafeCls_5979>, param5:int, param6:Boolean) : void
      {
         _SafeCls_48.log("[Catalog Viewer] Show Catalog Page: " + [param1,param2,param4.length,param5]);
         if(_SafeStr_2607 != null)
         {
            if(!_forceRefresh && _SafeStr_2607.pageId == param1)
            {
               if(param5 > -1)
               {
                  _SafeStr_2607.selectOffer(param5);
               }
               return;
            }
            disposeCurrentPage();
         }
         var _loc7_:_SafeCls_6075;
         _SafeStr_2607 = _loc7_ = new CatalogPage(this,param1,param2,param3,param4,_catalog,param6);
         _SafeStr_9167 = param1 > -12345678 ? param1 : _SafeStr_9167;
         if(_loc7_.window != null)
         {
            _container.addChild(_loc7_.window);
            _loc7_.window.height = _container.height;
            _container.width = _loc7_.window.width;
            _container.x = _container.parent.width - _container.width - 8;
            if(_container.x < 130)
            {
               _catalog.setLeftPaneVisibility(false);
            }
            else
            {
               _catalog.setLeftPaneVisibility(true);
            }
         }
         else
         {
            _SafeCls_48.log("[CatalogViewer] No window for page: " + param2);
         }
         _container.visible = true;
         _forceRefresh = false;
         _loc7_.selectOffer(param5);
      }
      
      public function disposeCurrentPage() : void
      {
         if(_SafeStr_2607 != null)
         {
            _container.removeChild(_SafeStr_2607.window);
            _SafeStr_2607.dispose();
            _container.invalidate();
         }
      }
      
      public function catalogWindowClosed() : void
      {
         if(_SafeStr_2607 != null)
         {
            _SafeStr_2607.closed();
         }
      }
      
      public function dispatchWidgetEvent(param1:Event) : Boolean
      {
         return _SafeStr_2607.dispatchWidgetEvent(param1);
      }
      
      public function getCurrentLayoutCode() : String
      {
         if(_SafeStr_2607 == null)
         {
            return "";
         }
         return _SafeStr_2607.layoutCode;
      }
      
      public function get currentPage() : _SafeCls_6075
      {
         return _SafeStr_2607;
      }
      
      public function showSearchResults(param1:Vector.<_SafeCls_5982>) : void
      {
         var _loc3_:_SafeCls_5979 = null;
         if(_SafeStr_2607 != null)
         {
            _container.removeChild(_SafeStr_2607.window);
            _SafeStr_2607.dispose();
         }
         var _loc2_:Vector.<_SafeCls_5979> = new Vector.<_SafeCls_5979>(0);
         for each(var _loc5_ in param1)
         {
            _loc3_ = new FurnitureOffer(_loc5_,_catalog);
            _loc2_.push(_loc3_);
         }
         var _loc4_:_SafeCls_6075;
         _SafeStr_2607 = _loc4_ = new CatalogPage(this,-1,"default_3x3",new PageLocalization(["catalog_header_roombuilder","credits_v3_teaser"],["${catalog.search.results}"]),_loc2_,_catalog,false,1);
         if(_loc4_.window != null)
         {
            _container.addChild(_loc4_.window);
            _loc4_.window.width = _container.width;
            _loc4_.window.height = _container.height;
         }
         else
         {
            _SafeCls_48.log("[CatalogViewer] No window for page: <SEARCH>");
         }
         _container.visible = true;
      }
      
      public function get viewerTags() : Array
      {
         return _container ? _container.tags : [];
      }
      
      public function setForceRefresh() : void
      {
         _forceRefresh = true;
      }
      
      public function get previousPageId() : int
      {
         return _SafeStr_9167;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6060 = "_-m0"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6097 = "_-as"
 * @identifier _SafeStr_2607 = "_-W8"
 * @identifier _SafeStr_9167 = "_-e5"
 */
