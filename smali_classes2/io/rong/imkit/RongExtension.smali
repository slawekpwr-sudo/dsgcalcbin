.class public Lio/rong/imkit/RongExtension;
.super Landroid/widget/LinearLayout;
.source "RongExtension.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/RongExtension$VisibilityState;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RongExtension"


# instance fields
.field collapsed:Z

.field private hasEverDrawn:Z

.field isKeyBoardActive:Z

.field private lastState:Lio/rong/imkit/RongExtension$VisibilityState;

.field private mContainerLayout:Landroid/view/ViewGroup;

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mEditText:Landroid/widget/EditText;

.field private mEditTextLayout:Landroid/view/View;

.field private mEmoticonToggle:Landroid/widget/ImageView;

.field private mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

.field private mExtensionBar:Landroid/view/ViewGroup;

.field private mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

.field private mExtensionModuleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/IExtensionModule;",
            ">;"
        }
    .end annotation
.end field

.field private mFragment:Landroid/support/v4/app/Fragment;

.field private mInputMenuList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/InputMenu;",
            ">;"
        }
    .end annotation
.end field

.field private mMainBar:Landroid/widget/LinearLayout;

.field private mMenuContainer:Landroid/view/ViewGroup;

.field private mPSDivider:Landroid/view/View;

.field private mPSMenu:Landroid/widget/ImageView;

.field private mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

.field private mPluginLayout:Landroid/view/ViewGroup;

.field private mPluginToggle:Landroid/widget/ImageView;

.field private mSendToggle:Landroid/widget/FrameLayout;

.field private mStyle:Lio/rong/imkit/InputBar$Style;

.field private mSwitchLayout:Landroid/view/ViewGroup;

.field private mTargetId:Ljava/lang/String;

.field private mUserId:Ljava/lang/String;

.field private mVoiceInputToggle:Landroid/view/View;

.field private mVoiceToggle:Landroid/widget/ImageView;

.field private mVoiceToggleClickListener:Landroid/view/View$OnClickListener;

.field private moreClickAdapter:Lio/rong/imkit/actions/IMoreClickAdapter;

.field originalBottom:I

.field originalTop:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 101
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    sget-object p1, Lio/rong/imkit/RongExtension$VisibilityState;->EXTENSION_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    iput-object p1, p0, Lio/rong/imkit/RongExtension;->lastState:Lio/rong/imkit/RongExtension$VisibilityState;

    const/4 p1, 0x0

    .line 92
    iput-boolean p1, p0, Lio/rong/imkit/RongExtension;->hasEverDrawn:Z

    .line 1064
    iput-boolean p1, p0, Lio/rong/imkit/RongExtension;->isKeyBoardActive:Z

    const/4 v0, 0x1

    .line 1147
    iput-boolean v0, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    .line 1148
    iput p1, p0, Lio/rong/imkit/RongExtension;->originalTop:I

    .line 1149
    iput p1, p0, Lio/rong/imkit/RongExtension;->originalBottom:I

    .line 102
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->initView()V

    .line 103
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->initData()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 113
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 91
    sget-object v0, Lio/rong/imkit/RongExtension$VisibilityState;->EXTENSION_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->lastState:Lio/rong/imkit/RongExtension$VisibilityState;

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lio/rong/imkit/RongExtension;->hasEverDrawn:Z

    .line 1064
    iput-boolean v0, p0, Lio/rong/imkit/RongExtension;->isKeyBoardActive:Z

    const/4 v1, 0x1

    .line 1147
    iput-boolean v1, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    .line 1148
    iput v0, p0, Lio/rong/imkit/RongExtension;->originalTop:I

    .line 1149
    iput v0, p0, Lio/rong/imkit/RongExtension;->originalBottom:I

    .line 114
    sget-object v0, Lio/rong/imkit/R$styleable;->RongExtension:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 115
    sget p2, Lio/rong/imkit/R$styleable;->RongExtension_RCStyle:I

    const/16 v0, 0x123

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 116
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 117
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->initView()V

    .line 118
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->initData()V

    .line 120
    invoke-static {p2}, Lio/rong/imkit/InputBar$Style;->getStyle(I)Lio/rong/imkit/InputBar$Style;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/RongExtension;->mStyle:Lio/rong/imkit/InputBar$Style;

    .line 121
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mStyle:Lio/rong/imkit/InputBar$Style;

    if-eqz p1, :cond_0

    .line 122
    invoke-virtual {p0, p1}, Lio/rong/imkit/RongExtension;->setInputBarStyle(Lio/rong/imkit/InputBar$Style;)V

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/RongExtension;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lio/rong/imkit/RongExtension;->setExtensionBarVisibility(I)V

    return-void
.end method

.method static synthetic access$100(Lio/rong/imkit/RongExtension;)Landroid/view/ViewGroup;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$1000(Lio/rong/imkit/RongExtension;)Landroid/widget/FrameLayout;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lio/rong/imkit/RongExtension;)Landroid/view/ViewGroup;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$1200(Lio/rong/imkit/RongExtension;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/imkit/RongExtension;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lio/rong/imkit/RongExtension;->hasEverDrawn:Z

    return p0
.end method

.method static synthetic access$1302(Lio/rong/imkit/RongExtension;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lio/rong/imkit/RongExtension;->hasEverDrawn:Z

    return p1
.end method

.method static synthetic access$1400(Lio/rong/imkit/RongExtension;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mEditTextLayout:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1500(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideInputKeyBoard()V

    return-void
.end method

.method static synthetic access$1600(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->showVoiceInputToggle()V

    return-void
.end method

.method static synthetic access$1700(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideVoiceInputToggle()V

    return-void
.end method

.method static synthetic access$1800(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setPluginBoard()V

    return-void
.end method

.method static synthetic access$1900(Lio/rong/imkit/RongExtension;)Z
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->isKeyBoardActive()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lio/rong/imkit/RongExtension;)Lio/rong/imkit/IExtensionClickListener;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    return-object p0
.end method

.method static synthetic access$2000(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setEmoticonBoard()V

    return-void
.end method

.method static synthetic access$2100(Lio/rong/imkit/RongExtension;)Ljava/util/List;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mInputMenuList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2200(Lio/rong/imkit/RongExtension;ILjava/util/List;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/RongExtension;->setMenuVisibility(ILjava/util/List;)V

    return-void
.end method

.method static synthetic access$2300(Lio/rong/imkit/RongExtension;)Lio/rong/imkit/plugin/PluginAdapter;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/RongExtension;)Landroid/view/ViewGroup;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/RongExtension;)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/RongExtension;)Landroid/widget/EditText;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$600(Lio/rong/imkit/RongExtension;)Landroid/widget/ImageView;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->showInputKeyBoard()V

    return-void
.end method

.method static synthetic access$800(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hidePluginBoard()V

    return-void
.end method

.method static synthetic access$900(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideEmoticonBoard()V

    return-void
.end method

.method private hideEmoticonBoard()V
    .locals 2

    .line 987
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setVisibility(I)V

    .line 988
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_emotion_toggle_selector:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private hideInputKeyBoard()V
    .locals 3

    .line 1071
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1072
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1073
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 1074
    iput-boolean v2, p0, Lio/rong/imkit/RongExtension;->isKeyBoardActive:Z

    return-void
.end method

.method private hidePluginBoard()V
    .locals 2

    .line 1018
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 1019
    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/PluginAdapter;->setVisibility(I)V

    .line 1020
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/PluginAdapter;->getPager()Landroid/view/View;

    move-result-object v0

    .line 1021
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/plugin/PluginAdapter;->removePager(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private hideVoiceInputToggle()V
    .locals 4

    .line 975
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_voice_toggle_selector:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 976
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 977
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mUserId:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->NORMAL:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    invoke-static {v0, v1, v2, v3}, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->setExtensionBarState(Landroid/content/Context;Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;)V

    return-void
.end method

.method private initData()V
    .locals 5

    .line 685
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongExtensionManager;->getExtensionModules()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionModuleList:Ljava/util/List;

    .line 686
    new-instance v0, Lio/rong/imkit/plugin/PluginAdapter;

    invoke-direct {v0}, Lio/rong/imkit/plugin/PluginAdapter;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    .line 687
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    new-instance v1, Lio/rong/imkit/RongExtension$4;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$4;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/PluginAdapter;->setOnPluginClickListener(Lio/rong/imkit/plugin/IPluginClickListener;)V

    .line 696
    new-instance v0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-direct {v0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    .line 697
    new-instance v0, Lio/rong/imkit/actions/MoreClickAdapter;

    invoke-direct {v0}, Lio/rong/imkit/actions/MoreClickAdapter;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->moreClickAdapter:Lio/rong/imkit/actions/IMoreClickAdapter;

    .line 698
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mUserId:Ljava/lang/String;

    .line 700
    :try_start_0
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "rc_extension_history"

    const-string v3, "bool"

    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 701
    invoke-static {v0}, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->setEnableHistory(Z)V

    .line 702
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v0}, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->addExceptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)V
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "RongExtension"

    const-string v2, "rc_extension_history not configure in rc_configuration.xml"

    .line 704
    invoke-static {v1, v2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private initEmoticonTabs()V
    .locals 4

    .line 220
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionModuleList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 221
    invoke-interface {v1}, Lio/rong/imkit/IExtensionModule;->getEmoticonTabs()Ljava/util/List;

    move-result-object v2

    .line 222
    iget-object v3, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->initTabs(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initPanelStyle()V
    .locals 4

    .line 1133
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mUserId:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v0, v1, v2}, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->getExtensionBarState(Landroid/content/Context;Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    move-result-object v0

    .line 1134
    sget-object v1, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->NORMAL:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-ne v0, v1, :cond_0

    .line 1135
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_voice_toggle_selector:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1136
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditTextLayout:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1137
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1139
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_keyboard_selector:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1140
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditTextLayout:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1141
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1142
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1143
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private initPlugins()V
    .locals 3

    .line 211
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionModuleList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 212
    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-interface {v1, v2}, Lio/rong/imkit/IExtensionModule;->getPluginModules(Lio/rong/imlib/model/Conversation$ConversationType;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 213
    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    if-eqz v2, :cond_0

    .line 214
    invoke-virtual {v2, v1}, Lio/rong/imkit/plugin/PluginAdapter;->addPlugins(Ljava/util/List;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private initView()V
    .locals 4

    const/4 v0, 0x1

    .line 710
    invoke-virtual {p0, v0}, Lio/rong/imkit/RongExtension;->setOrientation(I)V

    .line 711
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$color;->rc_extension_normal:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lio/rong/imkit/RongExtension;->setBackgroundColor(I)V

    .line 712
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$layout;->rc_ext_extension_bar:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    .line 714
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v2, Lio/rong/imkit/R$id;->ext_main_bar:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    .line 715
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v2, Lio/rong/imkit/R$id;->rc_switch_layout:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lio/rong/imkit/RongExtension;->mSwitchLayout:Landroid/view/ViewGroup;

    .line 716
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v2, Lio/rong/imkit/R$id;->rc_container_layout:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    .line 717
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v2, Lio/rong/imkit/R$id;->rc_plugin_layout:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    .line 719
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$layout;->rc_ext_input_edit_text:I

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lio/rong/imkit/RongExtension;->mEditTextLayout:Landroid/view/View;

    .line 720
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mEditTextLayout:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 721
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mEditTextLayout:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 723
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$layout;->rc_ext_voice_input:I

    iget-object v3, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v1, v2, v3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 724
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_audio_input_toggle:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    .line 725
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 727
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_edit_text:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    .line 728
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_send_toggle:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    .line 729
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_plugin_toggle:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginToggle:Landroid/widget/ImageView;

    .line 731
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    new-instance v1, Lio/rong/imkit/RongExtension$5;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$5;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 752
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    new-instance v1, Lio/rong/imkit/RongExtension$6;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$6;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 762
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    new-instance v1, Lio/rong/imkit/RongExtension$7;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$7;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 809
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    new-instance v1, Lio/rong/imkit/RongExtension$8;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$8;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 816
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/RongExtension$9;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$9;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 838
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_voice_toggle:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    .line 839
    new-instance v0, Lio/rong/imkit/RongExtension$10;

    invoke-direct {v0, p0}, Lio/rong/imkit/RongExtension$10;-><init>(Lio/rong/imkit/RongExtension;)V

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggleClickListener:Landroid/view/View$OnClickListener;

    .line 872
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mVoiceToggleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 874
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    new-instance v1, Lio/rong/imkit/RongExtension$11;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$11;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 883
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    new-instance v1, Lio/rong/imkit/RongExtension$12;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$12;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 894
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginToggle:Landroid/widget/ImageView;

    new-instance v1, Lio/rong/imkit/RongExtension$13;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$13;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 904
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_emoticon_toggle:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    .line 905
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    new-instance v1, Lio/rong/imkit/RongExtension$14;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$14;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 926
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_switch_to_menu:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mPSMenu:Landroid/widget/ImageView;

    .line 927
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPSMenu:Landroid/widget/ImageView;

    new-instance v1, Lio/rong/imkit/RongExtension$15;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongExtension$15;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 934
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    sget v1, Lio/rong/imkit/R$id;->rc_switch_divider:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mPSDivider:Landroid/view/View;

    .line 936
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Lio/rong/imkit/RongExtension;->addView(Landroid/view/View;)V

    return-void
.end method

.method private isKeyBoardActive()Z
    .locals 1

    .line 1067
    iget-boolean v0, p0, Lio/rong/imkit/RongExtension;->isKeyBoardActive:Z

    return v0
.end method

.method private setC()V
    .locals 2

    .line 1128
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1129
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private setCE()V
    .locals 2

    .line 1106
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 1107
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    goto :goto_0

    .line 1109
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 1111
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1112
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1113
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private setEC()V
    .locals 2

    .line 1117
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 1118
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    goto :goto_0

    .line 1120
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 1122
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1123
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1124
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private setEmoticonBoard()V
    .locals 4

    .line 992
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->isInitialized()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 993
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 994
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setVisibility(I)V

    .line 995
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 996
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_emotion_toggle_selector:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 997
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->showInputKeyBoard()V

    goto :goto_0

    .line 999
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, v3}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setVisibility(I)V

    .line 1000
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setSelected(Z)V

    .line 1001
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 1002
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_keyboard_selector:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 1005
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->bindView(Landroid/view/ViewGroup;)V

    .line 1006
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, v3}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setVisibility(I)V

    .line 1007
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setSelected(Z)V

    .line 1008
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 1009
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_keyboard_selector:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1011
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1012
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1013
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private setExtensionBarVisibility(I)V
    .locals 1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 250
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideEmoticonBoard()V

    .line 251
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hidePluginBoard()V

    .line 252
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideInputKeyBoard()V

    .line 254
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionBar:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method private setMenuVisibility(ILjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lio/rong/imkit/InputMenu;",
            ">;)V"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 259
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 260
    sget v2, Lio/rong/imkit/R$layout;->rc_ext_menu_container:I

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-object v2, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    .line 261
    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    sget v4, Lio/rong/imkit/R$id;->rc_switch_to_keyboard:I

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v4, Lio/rong/imkit/RongExtension$1;

    invoke-direct {v4, p0}, Lio/rong/imkit/RongExtension$1;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x0

    .line 268
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_1

    .line 269
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/InputMenu;

    .line 270
    sget v5, Lio/rong/imkit/R$layout;->rc_ext_root_menu_item:I

    invoke-virtual {v0, v5, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 271
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x1

    invoke-direct {v6, v8, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 272
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    sget v6, Lio/rong/imkit/R$id;->rc_menu_title:I

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 274
    iget-object v7, v4, Lio/rong/imkit/InputMenu;->title:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 275
    sget v6, Lio/rong/imkit/R$id;->rc_menu_icon:I

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 276
    iget-object v7, v4, Lio/rong/imkit/InputMenu;->subMenuList:Ljava/util/List;

    if-eqz v7, :cond_0

    iget-object v7, v4, Lio/rong/imkit/InputMenu;->subMenuList:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_0

    .line 277
    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 278
    sget v7, Lio/rong/imkit/R$drawable;->rc_menu_trangle:I

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 281
    :cond_0
    new-instance v6, Lio/rong/imkit/RongExtension$2;

    invoke-direct {v6, p0, v4, v2}, Lio/rong/imkit/RongExtension$2;-><init>(Lio/rong/imkit/RongExtension;Lio/rong/imkit/InputMenu;I)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 303
    iget-object v4, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    sget v6, Lio/rong/imkit/R$id;->rc_menu_bar:I

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 304
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 306
    :cond_1
    iget-object p2, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    invoke-virtual {p0, p2}, Lio/rong/imkit/RongExtension;->addView(Landroid/view/View;)V

    :cond_2
    const/16 p2, 0x8

    if-ne p1, p2, :cond_3

    .line 309
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setVisibility(I)V

    goto :goto_1

    .line 311
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private setPluginBoard()V
    .locals 5

    .line 1026
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/PluginAdapter;->isInitialized()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 1027
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/PluginAdapter;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 1028
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/PluginAdapter;->getPager()Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 1030
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-ne v3, v2, :cond_0

    const/4 v2, 0x0

    :cond_0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 1032
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/PluginAdapter;->setVisibility(I)V

    .line 1033
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setSelected(Z)V

    .line 1034
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->showInputKeyBoard()V

    goto :goto_1

    .line 1037
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_emotion_toggle_selector:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1038
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->isKeyBoardActive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1039
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lio/rong/imkit/RongExtension$16;

    invoke-direct {v2, p0}, Lio/rong/imkit/RongExtension$16;-><init>(Lio/rong/imkit/RongExtension;)V

    const-wide/16 v3, 0xc8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1046
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/PluginAdapter;->setVisibility(I)V

    .line 1048
    :goto_0
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideInputKeyBoard()V

    .line 1049
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideEmoticonBoard()V

    .line 1050
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setSelected(Z)V

    goto :goto_1

    .line 1053
    :cond_4
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_emotion_toggle_selector:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1054
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, p0}, Lio/rong/imkit/plugin/PluginAdapter;->bindView(Landroid/view/ViewGroup;)V

    .line 1055
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/PluginAdapter;->setVisibility(I)V

    .line 1056
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setSelected(Z)V

    .line 1057
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideInputKeyBoard()V

    .line 1058
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideEmoticonBoard()V

    .line 1060
    :goto_1
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideVoiceInputToggle()V

    .line 1061
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditTextLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setSC()V
    .locals 2

    .line 1099
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSwitchLayout:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 1100
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1101
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mSwitchLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1102
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private setSCE()V
    .locals 2

    .line 1086
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSwitchLayout:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 1087
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mSendToggle:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 1088
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    goto :goto_0

    .line 1090
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 1092
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1093
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mSwitchLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1094
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1095
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMainBar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mPluginLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private showInputKeyBoard()V
    .locals 3

    .line 1078
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1079
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1080
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 1081
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmoticonToggle:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setSelected(Z)V

    const/4 v0, 0x1

    .line 1082
    iput-boolean v0, p0, Lio/rong/imkit/RongExtension;->isKeyBoardActive:Z

    return-void
.end method

.method private showVoiceInputToggle()V
    .locals 4

    .line 981
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceInputToggle:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 982
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_keyboard_selector:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 983
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mUserId:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->VOICE:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    invoke-static {v0, v1, v2, v3}, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->setExtensionBarState(Landroid/content/Context;Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;)V

    return-void
.end method


# virtual methods
.method public addEmoticonExtraTab(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 581
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    .line 582
    invoke-virtual {v0, p1, p2, p3}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->addExtraTab(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public addEmoticonTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)V
    .locals 1

    .line 484
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 485
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->addTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public addEmoticonTab(ILio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)Z
    .locals 1

    .line 466
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 467
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->addTab(ILio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_0
    const-string p1, "RongExtension"

    const-string p2, "addEmoticonTab Failure"

    .line 469
    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public addPlugin(Lio/rong/imkit/plugin/IPluginModule;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 407
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/PluginAdapter;->addPlugin(Lio/rong/imkit/plugin/IPluginModule;)V

    :cond_0
    return-void
.end method

.method public addPluginPager(Landroid/view/View;)V
    .locals 1

    .line 438
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    if-eqz v0, :cond_0

    .line 439
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/PluginAdapter;->addPager(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public collapseExtension()V
    .locals 0

    .line 142
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hidePluginBoard()V

    .line 143
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideEmoticonBoard()V

    .line 144
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideInputKeyBoard()V

    return-void
.end method

.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 605
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public getEmoticonTabIndex(Ljava/lang/String;)I
    .locals 1

    .line 511
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 512
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTagTabIndex(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public getEmoticonTabs(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lio/rong/imkit/emoticon/IEmoticonTab;",
            ">;"
        }
    .end annotation

    .line 497
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 498
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTagTabs(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFragment()Landroid/support/v4/app/Fragment;
    .locals 1

    .line 596
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    return-object v0
.end method

.method public getInputEditText()Landroid/widget/EditText;
    .locals 1

    .line 385
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEditText:Landroid/widget/EditText;

    return-object v0
.end method

.method public getMenuVisibility()I
    .locals 1

    .line 328
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 329
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    return v0

    :cond_0
    const/16 v0, 0x8

    return v0
.end method

.method public getPluginModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/IPluginModule;",
            ">;"
        }
    .end annotation

    .line 428
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/PluginAdapter;->getPluginModules()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 614
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mTargetId:Ljava/lang/String;

    return-object v0
.end method

.method public hideMoreActionLayout()V
    .locals 3

    .line 947
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 961
    :cond_0
    invoke-direct {p0, v1}, Lio/rong/imkit/RongExtension;->setExtensionBarVisibility(I)V

    goto :goto_1

    .line 948
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mInputMenuList:Ljava/util/List;

    if-eqz v0, :cond_3

    .line 949
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->lastState:Lio/rong/imkit/RongExtension$VisibilityState;

    sget-object v2, Lio/rong/imkit/RongExtension$VisibilityState;->MENUCONTAINER_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    if-ne v0, v2, :cond_2

    const/16 v0, 0x8

    .line 950
    invoke-direct {p0, v0}, Lio/rong/imkit/RongExtension;->setExtensionBarVisibility(I)V

    .line 951
    invoke-virtual {p0, v1}, Lio/rong/imkit/RongExtension;->setMenuVisibility(I)V

    goto :goto_1

    .line 953
    :cond_2
    invoke-direct {p0, v1}, Lio/rong/imkit/RongExtension;->setExtensionBarVisibility(I)V

    .line 954
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPSMenu:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 955
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPSDivider:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 958
    :cond_3
    invoke-direct {p0, v1}, Lio/rong/imkit/RongExtension;->setExtensionBarVisibility(I)V

    .line 963
    :goto_1
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->moreClickAdapter:Lio/rong/imkit/actions/IMoreClickAdapter;

    invoke-interface {v0}, Lio/rong/imkit/actions/IMoreClickAdapter;->hideMoreActionLayout()V

    return-void
.end method

.method public isExtensionExpanded()Z
    .locals 1

    .line 156
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/PluginAdapter;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_2

    .line 157
    invoke-virtual {v0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public isMoreActionShown()Z
    .locals 1

    .line 971
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->moreClickAdapter:Lio/rong/imkit/actions/IMoreClickAdapter;

    invoke-interface {v0}, Lio/rong/imkit/actions/IMoreClickAdapter;->isMoreActionShown()Z

    move-result v0

    return v0
.end method

.method public onActivityPluginResult(IILandroid/content/Intent;)V
    .locals 11

    shr-int/lit8 v0, p1, 0x8

    add-int/lit8 v0, v0, -0x1

    and-int/lit16 p1, p1, 0xff

    .line 632
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/plugin/PluginAdapter;->getPluginModule(I)Lio/rong/imkit/plugin/IPluginModule;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 634
    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    if-ne p2, v1, :cond_2

    .line 635
    instance-of v1, v0, Lio/rong/imkit/plugin/ImagePlugin;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    const-string v2, "sendOrigin"

    .line 636
    invoke-virtual {p3, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "android.intent.extra.RETURN_RESULT"

    .line 637
    invoke-virtual {p3, v2}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 638
    iget-object v3, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    invoke-interface {v3, v2, v1}, Lio/rong/imkit/IExtensionClickListener;->onImageResult(Ljava/util/List;Z)V

    goto :goto_0

    .line 639
    :cond_0
    instance-of v1, v0, Lio/rong/imkit/plugin/DefaultLocationPlugin;

    if-nez v1, :cond_1

    instance-of v1, v0, Lio/rong/imkit/plugin/CombineLocationPlugin;

    if-eqz v1, :cond_2

    :cond_1
    const-wide/16 v1, 0x0

    const-string v3, "lat"

    .line 640
    invoke-virtual {p3, v3, v1, v2}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v5

    const-string v3, "lng"

    .line 641
    invoke-virtual {p3, v3, v1, v2}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v7

    const-string v1, "poi"

    .line 642
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v1, "thumb"

    .line 643
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 644
    iget-object v4, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    invoke-interface/range {v4 .. v10}, Lio/rong/imkit/IExtensionClickListener;->onLocationResult(DDLjava/lang/String;Landroid/net/Uri;)V

    .line 647
    :cond_2
    :goto_0
    invoke-interface {v0, p1, p2, p3}, Lio/rong/imkit/plugin/IPluginModule;->onActivityResult(IILandroid/content/Intent;)V

    :cond_3
    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "RongExtension"

    const-string v1, "onDestroy"

    .line 130
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionModuleList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 132
    invoke-interface {v1}, Lio/rong/imkit/IExtensionModule;->onDetachedFromExtension()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 134
    iput-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    .line 135
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->hideInputKeyBoard()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 1153
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 1154
    iget p1, p0, Lio/rong/imkit/RongExtension;->originalTop:I

    if-eqz p1, :cond_2

    if-le p1, p3, :cond_1

    .line 1156
    iget p1, p0, Lio/rong/imkit/RongExtension;->originalBottom:I

    const/4 p2, 0x0

    if-le p1, p5, :cond_0

    iget-object p4, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    if-eqz p4, :cond_0

    iget-boolean v0, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    if-eqz v0, :cond_0

    .line 1157
    iput-boolean p2, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    sub-int/2addr p1, p3

    .line 1158
    invoke-interface {p4, p1}, Lio/rong/imkit/IExtensionClickListener;->onExtensionExpanded(I)V

    goto :goto_0

    .line 1159
    :cond_0
    iget-boolean p1, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    if-eqz p1, :cond_2

    .line 1160
    iput-boolean p2, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    sub-int p2, p5, p3

    .line 1161
    invoke-interface {p1, p2}, Lio/rong/imkit/IExtensionClickListener;->onExtensionExpanded(I)V

    goto :goto_0

    .line 1164
    :cond_1
    iget-boolean p1, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    if-eqz p1, :cond_2

    const/4 p2, 0x1

    .line 1165
    iput-boolean p2, p0, Lio/rong/imkit/RongExtension;->collapsed:Z

    .line 1166
    invoke-interface {p1}, Lio/rong/imkit/IExtensionClickListener;->onExtensionCollapsed()V

    .line 1170
    :cond_2
    :goto_0
    iget p1, p0, Lio/rong/imkit/RongExtension;->originalTop:I

    if-nez p1, :cond_3

    .line 1171
    iput p3, p0, Lio/rong/imkit/RongExtension;->originalTop:I

    .line 1172
    iput p5, p0, Lio/rong/imkit/RongExtension;->originalBottom:I

    :cond_3
    return-void
.end method

.method public onRequestPermissionResult(I[Ljava/lang/String;[I)Z
    .locals 7

    shr-int/lit8 v0, p1, 0x8

    add-int/lit8 v0, v0, -0x1

    and-int/lit16 v4, p1, 0xff

    .line 654
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/PluginAdapter;->getPluginModule(I)Lio/rong/imkit/plugin/IPluginModule;

    move-result-object p1

    .line 655
    instance-of v0, p1, Lio/rong/imkit/plugin/IPluginRequestPermissionResultCallback;

    if-eqz v0, :cond_0

    .line 656
    move-object v1, p1

    check-cast v1, Lio/rong/imkit/plugin/IPluginRequestPermissionResultCallback;

    iget-object v2, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    move-object v3, p0

    move-object v5, p2

    move-object v6, p3

    invoke-interface/range {v1 .. v6}, Lio/rong/imkit/plugin/IPluginRequestPermissionResultCallback;->onRequestPermissionResult(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;I[Ljava/lang/String;[I)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public refreshEmoticonTabIcon(Lio/rong/imkit/emoticon/IEmoticonTab;Landroid/graphics/drawable/Drawable;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 395
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 396
    invoke-virtual {v0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->refreshTabIcon(Lio/rong/imkit/emoticon/IEmoticonTab;Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public removeEmoticonTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)Z
    .locals 1

    .line 527
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 528
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->removeTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public removePlugin(Lio/rong/imkit/plugin/IPluginModule;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 418
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/PluginAdapter;->removePlugin(Lio/rong/imkit/plugin/IPluginModule;)V

    :cond_0
    return-void
.end method

.method public removePluginPager(Landroid/view/View;)V
    .locals 1

    .line 449
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 450
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/PluginAdapter;->removePager(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public requestPermissionForPluginResult([Ljava/lang/String;ILio/rong/imkit/plugin/IPluginModule;)V
    .locals 1

    and-int/lit16 v0, p2, -0x100

    if-nez v0, :cond_0

    .line 678
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, p3}, Lio/rong/imkit/plugin/PluginAdapter;->getPluginPosition(Lio/rong/imkit/plugin/IPluginModule;)I

    move-result p3

    add-int/lit8 p3, p3, 0x1

    shl-int/lit8 p3, p3, 0x8

    and-int/lit16 p2, p2, 0xff

    add-int/2addr p3, p2

    .line 680
    iget-object p2, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-static {p2, p1, p3}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/support/v4/app/Fragment;[Ljava/lang/String;I)Z

    return-void

    .line 676
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "requestCode must less than 256"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public resetEditTextLayoutDrawnStatus()V
    .locals 1

    const/4 v0, 0x0

    .line 1177
    iput-boolean v0, p0, Lio/rong/imkit/RongExtension;->hasEverDrawn:Z

    return-void
.end method

.method public setConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 196
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mTargetId:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 197
    iput-object p1, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 198
    iput-object p2, p0, Lio/rong/imkit/RongExtension;->mTargetId:Ljava/lang/String;

    .line 199
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mExtensionModuleList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 200
    invoke-interface {v1, p0}, Lio/rong/imkit/IExtensionModule;->onAttachedToExtension(Lio/rong/imkit/RongExtension;)V

    goto :goto_0

    .line 202
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->initPlugins()V

    .line 203
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->initEmoticonTabs()V

    .line 204
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->initPanelStyle()V

    .line 206
    :cond_1
    iput-object p1, p0, Lio/rong/imkit/RongExtension;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 207
    iput-object p2, p0, Lio/rong/imkit/RongExtension;->mTargetId:Ljava/lang/String;

    return-void
.end method

.method public setCurrentEmoticonTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)V
    .locals 1

    .line 540
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 541
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-virtual {v0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setCurrentTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setEmoticonTabBarAddClickListener(Lio/rong/imkit/emoticon/IEmoticonClickListener;)V
    .locals 1

    .line 568
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    .line 569
    invoke-virtual {v0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setOnEmoticonClickListener(Lio/rong/imkit/emoticon/IEmoticonClickListener;)V

    :cond_0
    return-void
.end method

.method public setEmoticonTabBarAddEnable(Z)V
    .locals 1

    .line 562
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    .line 563
    invoke-virtual {v0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setAddEnable(Z)V

    :cond_0
    return-void
.end method

.method public setEmoticonTabBarEnable(Z)V
    .locals 1

    .line 551
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mEmotionTabAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    if-eqz v0, :cond_0

    .line 552
    invoke-virtual {v0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->setTabViewEnable(Z)V

    :cond_0
    return-void
.end method

.method public setExtensionBarMode(Lio/rong/imlib/model/CustomServiceMode;)V
    .locals 1

    .line 350
    sget-object v0, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imlib$model$CustomServiceMode:[I

    invoke-virtual {p1}, Lio/rong/imlib/model/CustomServiceMode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 366
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    sget v0, Lio/rong/imkit/R$drawable;->rc_cs_admin_selector:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 367
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    new-instance v0, Lio/rong/imkit/RongExtension$3;

    invoke-direct {v0, p0}, Lio/rong/imkit/RongExtension$3;-><init>(Lio/rong/imkit/RongExtension;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setSC()V

    goto :goto_0

    .line 363
    :cond_1
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setC()V

    goto :goto_0

    .line 356
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mStyle:Lio/rong/imkit/InputBar$Style;

    if-eqz p1, :cond_3

    .line 357
    invoke-virtual {p0, p1}, Lio/rong/imkit/RongExtension;->setInputBarStyle(Lio/rong/imkit/InputBar$Style;)V

    .line 359
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    sget v0, Lio/rong/imkit/R$drawable;->rc_voice_toggle_selector:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 360
    iget-object p1, p0, Lio/rong/imkit/RongExtension;->mVoiceToggle:Landroid/widget/ImageView;

    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mVoiceToggleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 352
    :cond_4
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setC()V

    :goto_0
    return-void
.end method

.method public setExtensionClickListener(Lio/rong/imkit/IExtensionClickListener;)V
    .locals 0

    .line 623
    iput-object p1, p0, Lio/rong/imkit/RongExtension;->mExtensionClickListener:Lio/rong/imkit/IExtensionClickListener;

    return-void
.end method

.method public setFragment(Landroid/support/v4/app/Fragment;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    return-void
.end method

.method public setInputBarStyle(Lio/rong/imkit/InputBar$Style;)V
    .locals 1

    .line 169
    sget-object v0, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imkit$InputBar$Style:[I

    invoke-virtual {p1}, Lio/rong/imkit/InputBar$Style;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 183
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setSC()V

    goto :goto_0

    .line 180
    :cond_1
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setEC()V

    goto :goto_0

    .line 177
    :cond_2
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setCE()V

    goto :goto_0

    .line 174
    :cond_3
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setC()V

    goto :goto_0

    .line 171
    :cond_4
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->setSCE()V

    :goto_0
    return-void
.end method

.method public setInputMenu(Ljava/util/List;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/InputMenu;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 234
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 235
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPSMenu:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 236
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPSDivider:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 241
    iput-object p1, p0, Lio/rong/imkit/RongExtension;->mInputMenuList:Ljava/util/List;

    if-eqz p2, :cond_0

    const/16 p2, 0x8

    .line 243
    invoke-direct {p0, p2}, Lio/rong/imkit/RongExtension;->setExtensionBarVisibility(I)V

    .line 244
    invoke-direct {p0, v1, p1}, Lio/rong/imkit/RongExtension;->setMenuVisibility(ILjava/util/List;)V

    :cond_0
    return-void

    :cond_1
    const-string p1, "RongExtension"

    const-string p2, "setInputMenu no item"

    .line 238
    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setMenuVisibility(I)V
    .locals 1

    .line 319
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mMenuContainer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 320
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setMoreActionEnable(Z)V
    .locals 1

    .line 967
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->moreClickAdapter:Lio/rong/imkit/actions/IMoreClickAdapter;

    invoke-interface {v0, p1}, Lio/rong/imkit/actions/IMoreClickAdapter;->setMoreActionEnable(Z)V

    return-void
.end method

.method public showMoreActionLayout(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/actions/IClickActions;",
            ">;)V"
        }
    .end annotation

    .line 940
    invoke-virtual {p0}, Lio/rong/imkit/RongExtension;->getMenuVisibility()I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lio/rong/imkit/RongExtension$VisibilityState;->MENUCONTAINER_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    goto :goto_0

    :cond_0
    sget-object v0, Lio/rong/imkit/RongExtension$VisibilityState;->EXTENSION_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    :goto_0
    iput-object v0, p0, Lio/rong/imkit/RongExtension;->lastState:Lio/rong/imkit/RongExtension$VisibilityState;

    const/16 v0, 0x8

    .line 941
    invoke-direct {p0, v0}, Lio/rong/imkit/RongExtension;->setExtensionBarVisibility(I)V

    .line 942
    invoke-virtual {p0, v0}, Lio/rong/imkit/RongExtension;->setMenuVisibility(I)V

    .line 943
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->moreClickAdapter:Lio/rong/imkit/actions/IMoreClickAdapter;

    iget-object v1, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-interface {v0, p0, v1, p1}, Lio/rong/imkit/actions/IMoreClickAdapter;->bindView(Landroid/view/ViewGroup;Landroid/support/v4/app/Fragment;Ljava/util/List;)V

    return-void
.end method

.method public showRequestPermissionFailedAlter(Ljava/lang/String;)V
    .locals 1

    .line 1181
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 1182
    invoke-static {v0, p1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->showRequestPermissionFailedAlter(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public showSoftInput()V
    .locals 2

    .line 151
    invoke-direct {p0}, Lio/rong/imkit/RongExtension;->showInputKeyBoard()V

    .line 152
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mContainerLayout:Landroid/view/ViewGroup;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setSelected(Z)V

    return-void
.end method

.method public startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V
    .locals 1

    and-int/lit16 v0, p2, -0x100

    if-nez v0, :cond_0

    .line 670
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mPluginAdapter:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-virtual {v0, p3}, Lio/rong/imkit/plugin/PluginAdapter;->getPluginPosition(Lio/rong/imkit/plugin/IPluginModule;)I

    move-result p3

    .line 671
    iget-object v0, p0, Lio/rong/imkit/RongExtension;->mFragment:Landroid/support/v4/app/Fragment;

    add-int/lit8 p3, p3, 0x1

    shl-int/lit8 p3, p3, 0x8

    and-int/lit16 p2, p2, 0xff

    add-int/2addr p3, p2

    invoke-virtual {v0, p1, p3}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 668
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "requestCode must less than 256."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
