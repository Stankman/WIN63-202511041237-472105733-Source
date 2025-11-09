package com.sulake.habbo.catalog.special_items_display
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.special_items_display.model.FurniSpecialItem;
   import com.sulake.habbo.catalog.special_items_display.model._SafeCls_6163;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class SpecialItemsController extends _SafeCls_54 implements ILinkEventTracker, ISpecialItemsDisplay
   {
      
      public static const ITEM_TYPE_FURNI:String = "furni";
      
      private var _catalog:HabboCatalog;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _roomEngine:IRoomEngine;
      
      private var _key:String;
      
      private var _items:Vector.<_SafeCls_6163>;
      
      private var _SafeStr_6543:SpecialItemsView;
      
      public function SpecialItemsController(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1 as HabboCatalog;
         })]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "special_items_display/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         _key = _loc2_[1];
         if(parseSpecialItems())
         {
            openView();
         }
      }
      
      private function parseSpecialItems() : Boolean
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc9_:String = null;
         var _loc4_:String = null;
         var _loc5_:_SafeCls_6163 = null;
         var _loc7_:Vector.<_SafeCls_6163> = new Vector.<_SafeCls_6163>();
         var _loc8_:String = getProperty("special_items." + _key + ".items");
         var _loc6_:int = 0;
         var _loc10_:Array = _loc8_.split(";");
         for each(var _loc1_ in _loc10_)
         {
            _loc2_ = _loc1_.split(",",3);
            _loc3_ = _loc2_[0];
            _loc9_ = _loc2_[1];
            _loc4_ = _loc2_[2];
            _loc5_ = null;
            var _loc11_:* = _loc9_;
            if("furni" === _loc11_)
            {
               _loc5_ = new FurniSpecialItem(_loc6_,_key,_loc3_,this,_loc4_);
            }
            if(_loc5_ != null && _loc5_.isValid)
            {
               _loc7_.push(_loc5_);
               _loc6_ += 1;
            }
         }
         _items = _loc7_;
         return _loc7_.length > 0;
      }
      
      private function openView() : void
      {
         if(_SafeStr_6543 == null)
         {
            _SafeStr_6543 = new SpecialItemsView(this,_windowManager);
         }
         _SafeStr_6543.displayNewData();
         if(!_SafeStr_6543.isShowing())
         {
            _SafeStr_6543.show();
         }
      }
      
      public function get catalog() : HabboCatalog
      {
         return _catalog;
      }
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get key() : String
      {
         return _key;
      }
      
      public function get items() : Vector.<_SafeCls_6163>
      {
         return _items;
      }
      
      public function get view() : SpecialItemsView
      {
         return _SafeStr_6543;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _catalog = null;
         _sessionDataManager = null;
         _windowManager = null;
         _localizationManager = null;
         _roomEngine = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_6163 = "_-E1G"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
