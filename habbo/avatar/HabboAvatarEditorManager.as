package com.sulake.habbo.avatar
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.habbo.avatar.enum._SafeCls_6053;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.*;
   import flash.events.Event;
   
   public class HabboAvatarEditorManager extends _SafeCls_54 implements _SafeCls_4384, ILinkEventTracker
   {
      
      public static const _SafeStr_10807:uint = 1;
      
      public static const _SafeStr_10217:uint = 2;
      
      public static const _SafeStr_9784:uint = 3;
      
      private static const GENERIC:String = "generic";
      
      private var _windowManager:_SafeCls_4295;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _inventory:_SafeCls_4308;
      
      private var _localization:_SafeCls_52;
      
      private var _communication:_SafeCls_59;
      
      private var _catalog:IHabboCatalog;
      
      private var _sessionData:ISessionDataManager;
      
      private var _roomUI:IRoomUI;
      
      private var _SafeStr_6562:AvatarEditorMessageHandler;
      
      private var _editors:_SafeCls_58;
      
      public function HabboAvatarEditorManager(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _editors = new _SafeCls_58();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDCoreWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         },(flags & 3) == 0),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderManager = param1;
         },true,[{
            "type":"AVATAR_RENDER_READY",
            "callback":onAvatarRendererReady
         }]),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_4308):void
         {
            _inventory = param1;
         },(flags & 1) == 0,[]),new ComponentDependency(new IIDCoreLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboConfigurationManager(),null,true,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },(flags & 2) == 0),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionData = param1;
         }),new ComponentDependency(new IIDHabboRoomUI(),function(param1:IRoomUI):void
         {
            _roomUI = param1;
         },false)]);
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
         if(_communication)
         {
            _SafeStr_6562 = new AvatarEditorMessageHandler(this,_communication);
         }
      }
      
      override public function dispose() : void
      {
         if(_editors)
         {
            for each(var _loc1_ in _editors)
            {
               _loc1_.dispose();
               _loc1_ = null;
            }
            _editors = null;
         }
         if(_SafeStr_6562 != null)
         {
            _SafeStr_6562.dispose();
            _SafeStr_6562 = null;
         }
         super.dispose();
      }
      
      public function openEditor(param1:uint, param2:_SafeCls_6088, param3:Array = null, param4:Boolean = false, param5:String = null, param6:String = "generic") : _SafeCls_6138
      {
         var _loc7_:HabboAvatarEditor = _editors.getValue(param1);
         if(!_loc7_)
         {
            _loc7_ = new HabboAvatarEditor(param1,this);
            _editors.add(param1,_loc7_);
         }
         return _loc7_.openWindow(param2,param3,param4,param5,param6);
      }
      
      public function embedEditorToContext(param1:uint, param2:_SafeCls_5986, param3:_SafeCls_6088 = null, param4:Array = null, param5:Boolean = false, param6:Boolean = false) : Boolean
      {
         var _loc7_:HabboAvatarEditor = _editors.getValue(param1);
         if(_loc7_)
         {
            _loc7_.dispose();
         }
         _loc7_ = new HabboAvatarEditor(param1,this,param6);
         _editors.add(param1,_loc7_);
         _loc7_.embedToContext(param2,param3,param4,param5);
         return true;
      }
      
      public function loadAvatarInEditor(param1:uint, param2:String, param3:String, param4:int = 0) : void
      {
         var _loc5_:HabboAvatarEditor = _editors.getValue(param1) as HabboAvatarEditor;
         if(_loc5_)
         {
            return _loc5_.loadAvatarInEditor(param2,param3,param4);
         }
      }
      
      public function loadOwnAvatarInEditor(param1:uint) : void
      {
         var _loc2_:HabboAvatarEditor = _editors.getValue(param1) as HabboAvatarEditor;
         if(_loc2_)
         {
            if(_loc2_.hasNftOutfit())
            {
               return _loc2_.loadFallbackFigure();
            }
            return _loc2_.loadAvatarInEditor(sessionData.figure,sessionData.gender,sessionData.clubLevel);
         }
      }
      
      public function close(param1:uint) : void
      {
         if(!_editors)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _editors.getValue(param1) as HabboAvatarEditor;
         if(!_loc2_)
         {
            return;
         }
         if(!_SafeCls_6053.isDevelopmentEditor(param1))
         {
            _loc2_.figureData.avatarEffectType = inventory.getLastActivatedEffect();
         }
         switch(int(param1))
         {
            case 0:
               _loc2_.hide();
               break;
            case 1:
               _loc2_.hide();
               _loc2_.dispose();
               _editors.remove(param1);
               break;
            default:
               _loc2_.dispose();
               _editors.remove(param1);
               break;
            case 2:
         }
      }
      
      public function getEditor(param1:uint) : HabboAvatarEditor
      {
         return _editors.getValue(param1) as HabboAvatarEditor;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      private function onAvatarRendererReady(param1:Event = null) : void
      {
         this.events.dispatchEvent(new Event("AVATAR_EDITOR_READY"));
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get handler() : AvatarEditorMessageHandler
      {
         return _SafeStr_6562;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get sessionData() : ISessionDataManager
      {
         return _sessionData;
      }
      
      public function get inventory() : _SafeCls_4308
      {
         return _inventory;
      }
      
      public function get roomDesktop() : IRoomDesktop
      {
         return _roomUI.desktop;
      }
      
      public function get linkPattern() : String
      {
         return "avatareditor/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         var _loc3_:* = _loc2_[1];
         if("open" === _loc3_)
         {
            openEditor(0,null,null,true);
            loadOwnAvatarInEditor(0);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4384 = "_-z1L"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6053 = "_-at"
 * @identifier _SafeCls_6088 = "_-qx"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_9784 = "_-u1j"
 * @identifier _SafeStr_10217 = "_-y1o"
 * @identifier _SafeStr_10807 = "_-e1g"
 */
