.class public Lcom/yanhua/femv2/fragment/HexMainFragment;
.super Landroid/support/v4/app/Fragment;
.source "HexMainFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;
.implements Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;
.implements Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;
.implements Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;
.implements Lcom/yanhua/femv2/rongcloud/IRongCloudListener;


# static fields
.field private static final FILE_MANAGER_SAVE_AS_REQ_CODE:I = 0x100

.field private static final FILE_MANAGER_SELECT_REQ_CODE:I = 0x101

.field private static final FILE_REQ_SAVE_DLG_BTN_INDEX_CANCEL:I = 0x3

.field private static final FILE_REQ_SAVE_DLG_BTN_INDEX_NOT_SAVE:I = 0x2

.field private static final FILE_REQ_SAVE_DLG_BTN_INDEX_SAVE:I = 0x1

.field private static final FILE_SUFFIX_BIN:Ljava/lang/String; = ".bin"

.field private static final FILE_SUFFIX_BLOCK:Ljava/lang/String; = "_bk.yh"

.field private static final FILE_SUFFIX_SAVE_DEF:Ljava/lang/String; = ".yh"

.field private static final FILE_SUFFIX_YH:Ljava/lang/String; = ".yh"

.field public static final LOAD_NORMAL:I = 0x0

.field private static final NEXT_STEP_NULL:I = -0x1

.field private static final NEXT_STEP_SHARE_FILE:I = 0x8

.field private static final NEXT_STEP_START_CONVERSATION:I = 0x9

.field private static final SAVE_REQ_DO_NOTHING:I = 0x6

.field private static final SAVE_REQ_EXIT_ACTIVITY:I = 0x0

.field private static final SAVE_REQ_FILL_WITH_FILE:I = 0x7

.field private static final SAVE_REQ_LOAD_FILE:I = 0x3

.field private static final SAVE_REQ_READ_DATA_FROM_DEV:I = 0x1

.field private static final SAVE_REQ_SAVE_AS:I = 0x5

.field private static final SAVE_REQ_SELECT_DEVICE:I = 0x2

.field private static final SAVE_REQ_SHARE_FILE:I = 0x4

.field private static final SELECT_SHARE_OBJ_REQ_CODE:I = 0x110

.field public static final TAG:Ljava/lang/String;

.field private static mContentView:Landroid/view/View;


# instance fields
.field private final LOAD_FILES_FILTER:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private editPosition:Landroid/widget/TextView;

.field private fileNameTv:Landroid/widget/TextView;

.field firstAddressStr:Ljava/lang/String;

.field private friendMsgCount:I

.field private hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

.field private isBlockSelected:Z

.field isCheckDevData:Z

.field private isEnableAccessDev:Z

.field private isFileShared:Z

.field private isFromJS:Z

.field private isFromWeb:Z

.field private isNeedShowKeyboard:Z

.field private loadFilePath:Ljava/lang/String;

.field private mBlockSelEndAddr:I

.field private mBlockSelStartAddr:I

.field private mBlockSelTemAddr:I

.field private mBlockSelectEndTv:Landroid/widget/TextView;

.field private mBlockSelectLayout:Landroid/widget/LinearLayout;

.field private mBlockSelectStartTv:Landroid/widget/TextView;

.field private mBottomStatusEditPosView:Landroid/widget/LinearLayout;

.field private mBottomStatusView:Landroid/widget/LinearLayout;

.field private mChipName:Ljava/lang/String;

.field private mDialog:Landroid/app/Dialog;

.field private mEditDataListView:Landroid/widget/ListView;

.field private mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

.field private mIsEditModel:Z

.field private mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

.field private mMaxAddr:I

.field private mSaveData:[B

.field private menuViewMaxHeight:I

.field private menuViewMinHeight:I

.field private nextStep:I

.field private saveBlockFilePath:Ljava/lang/String;

.field secondAddressStr:Ljava/lang/String;

.field private shareFilePath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 97
    const-class v0, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 94
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, ".yh"

    const-string v2, ".bin"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->LOAD_FILES_FILTER:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 167
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isCheckDevData:Z

    .line 169
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->friendMsgCount:I

    const/4 v1, 0x1

    .line 171
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isEnableAccessDev:Z

    .line 172
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFromJS:Z

    .line 173
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFromWeb:Z

    .line 175
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFileShared:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/HexMainFragment;)I
    .locals 0

    .line 94
    iget p0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->friendMsgCount:I

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I
    .locals 0

    .line 94
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->friendMsgCount:I

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/HexMainFragment;)Landroid/app/Dialog;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I
    .locals 0

    .line 94
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    return p1
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/fragment/HexMainFragment;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getLoadFilePath()V

    return-void
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/fragment/HexMainFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFile(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/fragment/HexMainFragment;)Lcom/yanhua/femv2/ui/HexMenuView;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/HexMainFragment;Landroid/app/Dialog;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->dismissDlg(Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/fragment/HexMainFragment;)I
    .locals 0

    .line 94
    iget p0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    return p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I
    .locals 0

    .line 94
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    return p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/fragment/HexMainFragment;)I
    .locals 0

    .line 94
    iget p0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    return p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I
    .locals 0

    .line 94
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    return p1
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/fragment/HexMainFragment;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    return p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/fragment/HexMainFragment;)Lcom/yanhua/femv2/adapter/HexAdapter;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/fragment/HexMainFragment;II)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showSelectBlockInfo(II)V

    return-void
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->cancelBlockSelect()V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/fragment/HexMainFragment;IZ)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockSelectFun(IZ)V

    return-void
.end method

.method private cancelBlockSelect()V
    .locals 3

    .line 1160
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    if-eqz v0, :cond_0

    .line 1161
    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->clearSelect()V

    const/4 v0, -0x1

    .line 1162
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    const/4 v0, 0x0

    .line 1163
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    .line 1164
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    const v1, 0x7f100082

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemTitle(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method private checkDataForMenu()Z
    .locals 3

    .line 476
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    .line 477
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f10057a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private checkLoginForShare()Z
    .locals 2

    .line 1134
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 1137
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1139
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10005b

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private checkLoginState()Z
    .locals 2

    .line 483
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v0

    if-nez v0, :cond_0

    .line 484
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10005b

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private checkPin()V
    .locals 2

    .line 1156
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->exeCheckPin(I)V

    return-void
.end method

.method private dismissDlg()V
    .locals 1

    .line 403
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->dismissDlg(Landroid/app/Dialog;)V

    return-void
.end method

.method private dismissDlg(Landroid/app/Dialog;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 398
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 399
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private doBackPress()V
    .locals 2

    .line 493
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/HexMainFragment$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/HexMainFragment$3;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 502
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Exception when onBack"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/hex/KeyPress;

    invoke-direct {v1}, Lcom/yanhua/femv2/model/hex/KeyPress;-><init>()V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private edit(Z)V
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->setEditEnable(Z)V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 470
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->switchKeyboard(Z)V

    .line 471
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusEditPosView:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private enableEditorMenu(Z)V
    .locals 4

    .line 1169
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const v1, 0x7f09004e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1170
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const v3, 0x7f090051

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1171
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private exeBlockEndSelectFun()V
    .locals 3

    const/4 v0, 0x0

    .line 872
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    .line 873
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getCurrentSelPos()I

    move-result v1

    if-ltz v1, :cond_3

    .line 875
    rem-int/lit8 v2, v1, 0x2

    sub-int/2addr v1, v2

    .line 876
    iget v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    if-le v1, v2, :cond_0

    .line 877
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10014e

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 880
    :cond_0
    iget v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    if-ltz v2, :cond_2

    if-ge v1, v2, :cond_1

    .line 883
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10014f

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 885
    :cond_1
    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    const/4 v1, 0x6

    .line 886
    invoke-direct {p0, v1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockSelectFun(IZ)V

    goto :goto_0

    .line 889
    :cond_2
    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    .line 890
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    div-int/lit8 v2, v1, 0x20

    rem-int/lit8 v1, v1, 0x20

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->setSelectPreState(II)V

    goto :goto_0

    .line 893
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1003fb

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private exeBlockSaveFun()V
    .locals 9

    .line 899
    iget v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_2

    iget v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    if-gt v0, v1, :cond_2

    .line 900
    div-int/lit8 v2, v0, 0x20

    .line 901
    div-int/lit8 v3, v1, 0x20

    .line 902
    rem-int/lit8 v4, v0, 0x20

    div-int/lit8 v4, v4, 0x2

    .line 903
    rem-int/lit8 v5, v1, 0x20

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v1, v0

    .line 904
    div-int/lit8 v1, v1, 0x2

    const/4 v0, 0x1

    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 905
    iget-object v6, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v6, v2}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object v6

    if-ne v2, v3, :cond_0

    .line 907
    invoke-virtual {v6}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v2

    sub-int/2addr v5, v4

    add-int/2addr v5, v0

    invoke-virtual {v1, v2, v4, v5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 910
    :cond_0
    invoke-virtual {v6}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v7

    invoke-virtual {v6}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v8

    array-length v8, v8

    sub-int/2addr v8, v4

    invoke-virtual {v1, v7, v4, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/2addr v2, v0

    :goto_0
    const/4 v4, 0x0

    if-ge v2, v3, :cond_1

    .line 912
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v7}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_1

    .line 913
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v7, v2}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object v7

    invoke-virtual {v7}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v7

    invoke-virtual {v6}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v8

    array-length v8, v8

    invoke-virtual {v1, v7, v4, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 916
    :cond_1
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v2

    add-int/2addr v5, v0

    invoke-virtual {v1, v2, v4, v5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 918
    :goto_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 919
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    .line 920
    sget-object v2, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "save-data:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeSaveAsFun(Z[B)V

    goto :goto_2

    .line 923
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1003fd

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private exeBlockSelectFun(IZ)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    const v2, 0x7f100082

    .line 719
    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f10007e

    .line 720
    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz p2, :cond_1

    .line 722
    iget-object v5, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v5, v1}, Lcom/yanhua/femv2/ui/HexMenuView;->getItemTitle(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    .line 723
    iget-object v2, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v2, v3, v1}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemTitle(Ljava/lang/String;I)V

    .line 725
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v7

    const v2, 0x7f100083

    .line 726
    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-array v2, v4, [Ljava/lang/Object;

    iget v3, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    div-int/lit8 v3, v3, 0x2

    .line 727
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    const-string v3, "%06X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v4, v4, [Ljava/lang/Object;

    iget v6, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    div-int/lit8 v6, v6, 0x2

    .line 728
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x6

    const/4 v14, 0x6

    const/4 v15, 0x0

    new-instance v2, Lcom/yanhua/femv2/fragment/HexMainFragment$4;

    invoke-direct {v2, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment$4;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    const-string v9, "000000"

    const-string v11, "000000"

    move-object v6, v1

    move-object/from16 v16, v2

    invoke-direct/range {v6 .. v16}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZLandroid/content/DialogInterface$OnClickListener;)V

    .line 749
    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->show()V

    goto :goto_0

    .line 752
    :cond_0
    iput-boolean v5, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    .line 753
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->cancelBlockSelect()V

    .line 754
    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelectLayout:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 758
    :cond_1
    iput-boolean v4, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    .line 759
    iget-object v2, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v2, v3, v1}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemTitle(Ljava/lang/String;I)V

    .line 760
    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    iget v2, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    iget v3, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->setSelectedBlock(II)V

    .line 761
    iget v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    iget v2, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showSelectBlockInfo(II)V

    :goto_0
    return-void
.end method

.method private exeBlockStartSelectFun()V
    .locals 3

    const/4 v0, 0x0

    .line 850
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    .line 852
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getCurrentSelPos()I

    move-result v1

    if-ltz v1, :cond_2

    .line 854
    rem-int/lit8 v2, v1, 0x2

    sub-int/2addr v1, v2

    .line 855
    iget v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    if-ltz v2, :cond_1

    if-le v1, v2, :cond_0

    .line 858
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10014f

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 860
    :cond_0
    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    const/4 v1, 0x6

    .line 861
    invoke-direct {p0, v1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockSelectFun(IZ)V

    goto :goto_0

    .line 864
    :cond_1
    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    .line 865
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    div-int/lit8 v2, v1, 0x20

    rem-int/lit8 v1, v1, 0x20

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->setSelectPreState(II)V

    goto :goto_0

    .line 868
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1003fb

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private exeFillFun(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12

    if-nez p1, :cond_0

    const-string p1, "000000"

    :cond_0
    move-object v3, p1

    const/4 p1, 0x0

    const/4 v0, 0x1

    const-string v1, "%06X"

    if-nez p2, :cond_1

    new-array p2, v0, [Ljava/lang/Object;

    .line 773
    iget v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    div-int/lit8 v2, v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p2, p1

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    :cond_1
    move-object v4, p2

    .line 774
    new-instance p2, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v5, 0x7f100083

    .line 775
    invoke-virtual {p0, v5}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v0, v0, [Ljava/lang/Object;

    iget v7, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    div-int/lit8 v7, v7, 0x2

    .line 777
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v0, p1

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    const/4 v8, 0x6

    const/4 v10, 0x0

    new-instance v11, Lcom/yanhua/femv2/fragment/HexMainFragment$5;

    invoke-direct {v11, p0}, Lcom/yanhua/femv2/fragment/HexMainFragment$5;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    const-string p1, "000000"

    move-object v0, p2

    move-object v1, v2

    move-object v2, v5

    move-object v5, p1

    move-object v9, p3

    invoke-direct/range {v0 .. v11}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)V

    .line 846
    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->show()V

    return-void
.end method

.method private exeModifyFun(I)V
    .locals 3

    const v0, 0x7f10015b

    .line 704
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f1002a1

    .line 705
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 706
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v2, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->getItemTitle(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 707
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemTitle(Ljava/lang/String;I)V

    const/4 p1, 0x1

    .line 708
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mIsEditModel:Z

    .line 709
    iget p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->menuViewMinHeight:I

    iget v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->menuViewMaxHeight:I

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startAnim(II)V

    goto :goto_0

    .line 711
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v1, v0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemTitle(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 712
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mIsEditModel:Z

    .line 713
    iget p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->menuViewMaxHeight:I

    iget v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->menuViewMinHeight:I

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startAnim(II)V

    .line 715
    :goto_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mIsEditModel:Z

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->edit(Z)V

    return-void
.end method

.method private exeSave(Z)V
    .locals 2

    .line 621
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->needSaveData()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 622
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 623
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    const/4 v0, 0x1

    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefFileName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    .line 624
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexParse;->parseString(Ljava/util/List;)[B

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeSaveFile([BLjava/lang/String;)V

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    .line 627
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f10017a

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 629
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->editPosition:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1001cc

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private exeSaveAsFun(Z[B)V
    .locals 9

    .line 638
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    const-string v1, "exeSaveAsFun"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 640
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/4 v2, 0x1

    const-string v3, "type"

    .line 641
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v3, 0x0

    const-string v4, "orientation"

    .line 642
    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 643
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f100173

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "title"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const-string v6, "temp"

    .line 651
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 652
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ".tem"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v2

    .line 651
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez p2, :cond_0

    .line 655
    :try_start_0
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p2}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/HexParse;->parseString(Ljava/util/List;)[B

    move-result-object p2

    .line 656
    :cond_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 657
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 658
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto :goto_0

    .line 660
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_2

    .line 661
    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 663
    :cond_2
    :goto_0
    invoke-static {p2, v4}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/io/File;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 665
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    const-string p2, "file_data_path"

    const-string v4, "def_file_name"

    const-string v6, "def_file_path"

    if-eqz p1, :cond_3

    .line 669
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v6, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 670
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefFileName()Ljava/lang/String;

    move-result-object p1

    const-string v6, "."

    .line 671
    invoke-virtual {p1, v6}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    .line 672
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_bk.yh"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 673
    invoke-virtual {v1, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    invoke-virtual {v1, p2, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f100081

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v5, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 680
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 681
    new-instance p1, Ljava/io/File;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 683
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 684
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 685
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object v3

    .line 686
    :cond_4
    invoke-virtual {v1, v6, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 691
    :cond_5
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v6, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 692
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefFileName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 696
    :goto_2
    invoke-virtual {v1, p2, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 699
    :goto_3
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 p1, 0x100

    .line 700
    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private exeSaveFile([BLjava/lang/String;)V
    .locals 1

    .line 1174
    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p2, 0x7f10017a

    goto :goto_0

    :cond_0
    const p2, 0x7f100179

    .line 1176
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 1178
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->applyModify()V

    :cond_1
    return-void
.end method

.method private exeShareFun(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 928
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    .line 929
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v1

    if-eqz v1, :cond_3

    if-nez v0, :cond_0

    goto :goto_1

    .line 933
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const v1, 0x5f5e100

    if-eq v1, v0, :cond_2

    const v1, 0xbebc200

    if-ne v1, v0, :cond_1

    goto :goto_0

    .line 960
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFile(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void

    .line 930
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f10005b

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static getAddrViewWidth()I
    .locals 2

    .line 381
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const v1, 0x7f09004d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 383
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method private getDefFileName()Ljava/lang/String;
    .locals 3

    .line 1183
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getHexCarArg()Lcom/yanhua/femv2/support/HexCarArg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/HexCarArg;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mChipName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1185
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1188
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1189
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1191
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mChipName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ".yh"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/utils/VeDate;->getNowTime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 1192
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mChipName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/VeDate;->getNowTime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method private getDefRootDir()Ljava/lang/String;
    .locals 1

    const-string v0, "ic"

    .line 1195
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getHexColumnWidth()I
    .locals 2

    .line 390
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const v1, 0x7f0901ad

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 392
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method private getLoadFilePath()V
    .locals 4

    .line 602
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 603
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/4 v2, 0x0

    const-string v3, "type"

    .line 604
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v3, "orientation"

    .line 605
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 606
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f100176

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object v2

    const-string v3, "def_file_path"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->LOAD_FILES_FILTER:Ljava/util/ArrayList;

    const-string v3, "file_filter_list"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 616
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 v1, 0x101

    .line 617
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private loadFile(ILjava/lang/String;)V
    .locals 2

    .line 1040
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1041
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1042
    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1045
    :cond_0
    invoke-static {v0}, Lcom/yanhua/femv2/utils/HexParse;->parseFile(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 1046
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->openHexEditor(Ljava/util/List;)V

    goto :goto_0

    .line 1051
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f100172

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private needSaveData()Z
    .locals 3

    .line 407
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->hasData()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 408
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    .line 409
    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->hasModified()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static newInstance(Landroid/os/Bundle;)Lcom/yanhua/femv2/fragment/HexMainFragment;
    .locals 1

    .line 178
    new-instance v0, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-direct {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;-><init>()V

    .line 179
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private processUserReply()V
    .locals 3

    .line 578
    iget v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 589
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getLoadFilePath()V

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 586
    invoke-direct {p0, v0, v1, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showDevSelectDlg(JLjava/lang/String;)V

    goto :goto_0

    .line 583
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->readDataFromDev()V

    goto :goto_0

    .line 580
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :goto_0
    return-void
.end method

.method private readDataFromDev()V
    .locals 2

    .line 1152
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->exeCheckPin(I)V

    return-void
.end method

.method private shareFile(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 12

    .line 982
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const v1, 0x5f5e100

    if-le v0, v1, :cond_3

    .line 983
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "1"

    .line 985
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const v3, 0x7f100436

    goto :goto_0

    :cond_0
    const v3, 0x7f100547

    :goto_0
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 986
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_2

    .line 987
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    rem-int/2addr v3, v1

    .line 988
    sget-object v1, Lcom/yanhua/femv2/common/AppContext;->userInfoProvider:Lcom/yanhua/femv2/rongcloud/provider/UserInfoProvider;

    .line 989
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 988
    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/rongcloud/provider/UserInfoProvider;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v1

    .line 990
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f100437

    goto :goto_1

    :cond_1
    const v0, 0x7f100548

    :goto_1
    new-array v3, v5, [Ljava/lang/Object;

    .line 991
    invoke-virtual {v1}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v2

    .line 990
    invoke-virtual {p0, v0, v3}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 993
    :cond_2
    invoke-static {v3}, Lio/rong/message/InformationNotificationMessage;->obtain(Ljava/lang/String;)Lio/rong/message/InformationNotificationMessage;

    move-result-object v0

    .line 994
    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, v1, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 995
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v6

    sget-object v7, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v9, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    .line 996
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v10

    const/4 v11, 0x0

    move-object v8, p2

    .line 995
    invoke-virtual/range {v6 .. v11}, Lio/rong/imkit/RongIM;->insertOutgoingMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/Message$SentStatus;Lio/rong/imlib/model/MessageContent;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 997
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    invoke-virtual {v0, p2, v5}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 1001
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFilePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1002
    invoke-static {v0}, Lio/rong/message/FileMessage;->obtain(Landroid/net/Uri;)Lio/rong/message/FileMessage;

    move-result-object v0

    const-string v1, "0"

    .line 1003
    invoke-virtual {v0, v1}, Lio/rong/message/FileMessage;->setExtra(Ljava/lang/String;)V

    .line 1004
    invoke-static {p2, p1, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 1005
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/activity/HexEditorActivity;

    const v0, 0x7f100442

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showProgress(Ljava/lang/String;)V

    .line 1007
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/HexMainFragment$7;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1, v1, v0}, Lio/rong/imkit/RongIM;->sendMediaMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;)V

    return-void
.end method

.method private shareFileToPrivateGroup(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 967
    new-instance v0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment$6;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    invoke-static {p2, p3, p4, v0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->createGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    return-void
.end method

.method private showDevSelectDlg(JLjava/lang/String;)V
    .locals 4

    .line 419
    sget-object p3, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {p3}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result p3

    const/4 v0, 0x1

    const-string v1, "ICProg"

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne p3, v3, :cond_0

    new-array p3, v3, [Ljava/lang/String;

    .line 420
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p3, v2

    const-string v1, "menual-II.xml"

    aput-object v1, p3, v0

    invoke-static {p3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    new-array p3, v3, [Ljava/lang/String;

    .line 422
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p3, v2

    const-string v1, "menual.xml"

    aput-object v1, p3, v0

    invoke-static {p3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 425
    :goto_0
    invoke-static {p3}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 427
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    const-string p2, "showDevSelectDlg, relationPath is null"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 432
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/fragment/HexMainFragment$2;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/yanhua/femv2/fragment/HexMainFragment$2;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;JLjava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method private showSaveReqDlg()V
    .locals 4

    .line 1121
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    const v2, 0x7f1005e9

    .line 1122
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f10024b

    .line 1123
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f1000a4

    .line 1124
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v1, 0x7f100174

    .line 1125
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1126
    new-instance v2, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v1, v0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 1127
    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->show()V

    .line 1128
    invoke-virtual {v2, p0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 1129
    iput-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private showSelectBlockInfo(II)V
    .locals 6

    .line 766
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelectLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 767
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelectStartTv:Landroid/widget/TextView;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    div-int/lit8 v4, p1, 0x20

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    rem-int/lit8 p1, p1, 0x20

    div-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v4, 0x1

    aput-object p1, v3, v4

    const-string p1, "%05X%01X"

    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 768
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelectEndTv:Landroid/widget/TextView;

    new-array v3, v2, [Ljava/lang/Object;

    div-int/lit8 v5, p2, 0x20

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v1

    rem-int/lit8 p2, p2, 0x20

    div-int/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, v4

    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private startAnim(II)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    .line 1246
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 1247
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1248
    new-instance p2, Lcom/yanhua/femv2/fragment/HexMainFragment$8;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/fragment/HexMainFragment$8;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method private switchKeyboard(Z)V
    .locals 1

    .line 1145
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/HexKeyboard;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1147
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move-object/from16 v3, p5

    if-eqz v1, :cond_c

    const/16 v4, 0x10

    if-eq v1, v4, :cond_d

    const/16 v4, 0x12

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v1, v4, :cond_4

    const/16 v4, 0x100

    if-eq v1, v4, :cond_0

    goto/16 :goto_3

    :cond_0
    if-ne v8, v2, :cond_1

    .line 520
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->dismissDlg()V

    goto/16 :goto_3

    :cond_1
    if-eqz v3, :cond_d

    .line 522
    array-length v1, v3

    if-le v1, v8, :cond_d

    .line 523
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->dismissDlg()V

    const/4 v1, 0x0

    .line 526
    array-length v2, v3

    const/4 v4, 0x6

    const/4 v9, 0x4

    if-le v2, v4, :cond_2

    .line 527
    new-instance v1, Lcom/yanhua/femv2/support/HexCarArg;

    aget-object v11, v3, v6

    aget-object v12, v3, v8

    aget-object v13, v3, v7

    aget-object v14, v3, v5

    aget-object v15, v3, v9

    const/4 v2, 0x5

    aget-object v16, v3, v2

    aget-object v17, v3, v4

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lcom/yanhua/femv2/support/HexCarArg;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 528
    :cond_2
    array-length v2, v3

    if-le v2, v9, :cond_3

    .line 529
    new-instance v1, Lcom/yanhua/femv2/support/HexCarArg;

    aget-object v11, v3, v6

    aget-object v12, v3, v8

    aget-object v13, v3, v7

    aget-object v14, v3, v5

    aget-object v15, v3, v9

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lcom/yanhua/femv2/support/HexCarArg;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 534
    :cond_3
    :goto_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 541
    :cond_4
    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->cancel()V

    if-eq v2, v8, :cond_7

    if-eq v2, v7, :cond_6

    if-eq v2, v5, :cond_5

    goto/16 :goto_3

    .line 568
    :cond_5
    sget-object v1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    const-string v2, "Cancel"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 564
    :cond_6
    sget-object v1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    const-string v2, "Not save"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->processUserReply()V

    goto/16 :goto_3

    .line 544
    :cond_7
    sget-object v1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    const-string v2, "Save"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    .line 546
    invoke-virtual {v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/HexParse;->parseString(Ljava/util/List;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mSaveData:[B

    if-nez v1, :cond_8

    goto :goto_2

    .line 551
    :cond_8
    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    if-eqz v1, :cond_a

    .line 552
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    new-array v1, v7, [Ljava/lang/String;

    .line 553
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefFileName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v8

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    .line 554
    :cond_9
    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mSaveData:[B

    iget-object v2, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeSaveFile([BLjava/lang/String;)V

    goto :goto_1

    .line 556
    :cond_a
    iget-object v1, v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mSaveData:[B

    new-array v2, v7, [Ljava/lang/String;

    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefRootDir()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefFileName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v8

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeSaveFile([BLjava/lang/String;)V

    .line 561
    :goto_1
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->processUserReply()V

    goto :goto_3

    .line 547
    :cond_b
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f10057a

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 514
    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->dismissDlg()V

    :cond_d
    :goto_3
    return-void
.end method

.method public getWriteDevData()[B
    .locals 1

    .line 1117
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/HexParse;->parseString(Ljava/util/List;)[B

    move-result-object v0

    return-object v0
.end method

.method public invalidateLoadPath()V
    .locals 2

    const/4 v0, 0x0

    .line 1055
    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    .line 1057
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const-string v1, ""

    .line 1058
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1059
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public isCheckDevData()Z
    .locals 1

    .line 368
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isCheckDevData:Z

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 6

    .line 290
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne v0, p2, :cond_f

    const/16 p2, 0x100

    const/16 v1, 0x8

    const/16 v2, 0x110

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "ret_file_path"

    if-eq p1, p2, :cond_9

    const/16 p2, 0x101

    if-eq p1, p2, :cond_7

    if-eq p1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    const-string p1, "select_conversation_type_key"

    .line 335
    invoke-virtual {p3, p1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ne v4, p1, :cond_1

    .line 338
    sget-object p1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    goto :goto_0

    :cond_1
    sget-object p1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 339
    :goto_0
    iget p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    const-string v2, "select_id_key"

    if-ne v1, p2, :cond_2

    .line 341
    invoke-virtual {p3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeShareFun(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/16 v1, 0x9

    if-ne v1, p2, :cond_6

    .line 344
    invoke-virtual {p3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 345
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    const v1, 0x5f5e100

    if-eq v1, p2, :cond_3

    const v1, 0xbebc200

    if-ne v1, p2, :cond_5

    .line 348
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    if-nez v1, :cond_4

    .line 350
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f10005b

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 353
    :cond_4
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    add-int/2addr p2, v1

    .line 355
    :cond_5
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 356
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v3, "select_name_key"

    .line 357
    invoke-virtual {p3, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 355
    invoke-virtual {v1, v2, p1, p2, p3}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    :cond_6
    :goto_1
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    goto/16 :goto_3

    :cond_7
    const/4 p1, 0x7

    .line 324
    iget p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    if-ne p1, p2, :cond_8

    .line 325
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->firstAddressStr:Ljava/lang/String;

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->secondAddressStr:Ljava/lang/String;

    invoke-virtual {p3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeFillFun(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    goto/16 :goto_3

    .line 329
    :cond_8
    invoke-virtual {p3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    .line 331
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {p0, v3, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFile(ILjava/lang/String;)V

    goto/16 :goto_3

    .line 295
    :cond_9
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    if-nez p1, :cond_a

    .line 296
    invoke-virtual {p3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    :cond_a
    const/4 p1, 0x4

    .line 298
    iget p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    if-ne p1, p2, :cond_c

    .line 299
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    if-nez p1, :cond_b

    .line 300
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFilePath:Ljava/lang/String;

    goto :goto_2

    .line 302
    :cond_b
    invoke-virtual {p3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFilePath:Ljava/lang/String;

    .line 303
    :goto_2
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "activity_type_key"

    .line 304
    invoke-virtual {p1, p2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "orientation"

    .line 305
    invoke-virtual {p1, p2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 306
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f1000ed

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "title"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 307
    invoke-virtual {p0, p1, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 308
    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    goto :goto_3

    :cond_c
    const/4 p1, 0x6

    if-ne p1, p2, :cond_d

    .line 311
    invoke-virtual {p3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->saveBlockFilePath:Ljava/lang/String;

    goto :goto_3

    :cond_d
    const/4 p1, 0x5

    if-ne p1, p2, :cond_e

    .line 314
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 315
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {p0, v3, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFile(ILjava/lang/String;)V

    goto :goto_3

    .line 317
    :cond_e
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->applyModify()V

    .line 318
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 319
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 320
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->editPosition:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f1001cc

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 364
    :cond_f
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    :goto_3
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 185
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 186
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0700b1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->menuViewMinHeight:I

    .line 187
    iget p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->menuViewMinHeight:I

    mul-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->menuViewMaxHeight:I

    .line 188
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    const-string v1, "IS_JS_REQ"

    .line 190
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFromJS:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFromWeb:Z

    const-string v1, "FILESAVEPATH"

    .line 195
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    .line 200
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFromJS:Z

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFromWeb:Z

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isEnableAccessDev:Z

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const/4 p3, 0x0

    .line 207
    iput-object p3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mSaveData:[B

    const/4 p3, 0x0

    .line 208
    iput-boolean p3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mIsEditModel:Z

    .line 209
    iput-boolean p3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isCheckDevData:Z

    const/4 v0, -0x1

    .line 210
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelStartAddr:I

    .line 211
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelEndAddr:I

    .line 212
    iput v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelTemAddr:I

    const v0, 0x7f0c00ac

    .line 213
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    .line 215
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f090075

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelectLayout:Landroid/widget/LinearLayout;

    .line 216
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f0901b4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelectStartTv:Landroid/widget/TextView;

    .line 217
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f0901b2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelectEndTv:Landroid/widget/TextView;

    .line 219
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f0901ac

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/HexMenuView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    .line 220
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/ui/HexMenuView;->setCallback(Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;)V

    .line 222
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f0901af

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/HexKeyboard;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

    .line 223
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/ui/HexKeyboard;->setCallback(Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;)V

    .line 224
    new-instance p1, Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/yanhua/femv2/adapter/HexAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    .line 225
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->setCallback(Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;)V

    .line 226
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f090130

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mEditDataListView:Landroid/widget/ListView;

    .line 227
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f090086

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusView:Landroid/widget/LinearLayout;

    .line 228
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f090171

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusEditPosView:Landroid/widget/LinearLayout;

    .line 229
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f090134

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->editPosition:Landroid/widget/TextView;

    .line 230
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    const p2, 0x7f0900f2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    .line 232
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mEditDataListView:Landroid/widget/ListView;

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 234
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/fragment/HexMainFragment;->enableEditorMenu(Z)V

    .line 235
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/fragment/HexMainFragment;->switchKeyboard(Z)V

    .line 237
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isEnableAccessDev:Z

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->setEnableAccessDev(Z)V

    .line 238
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isFromWeb:Z

    if-eqz p1, :cond_0

    .line 239
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {p0, p3, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFile(ILjava/lang/String;)V

    .line 242
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->mContentView:Landroid/view/View;

    return-object p1
.end method

.method public onDataFocus(II)V
    .locals 5

    const/4 v0, 0x1

    .line 1209
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->switchKeyboard(Z)V

    mul-int/lit8 v1, p1, 0x20

    add-int/2addr v1, p2

    .line 1210
    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelTemAddr:I

    .line 1211
    sget-object v1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "row:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", columns:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusEditPosView:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1213
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->editPosition:Landroid/widget/TextView;

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v2

    div-int/2addr p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v0

    const-string p1, "%1$05x%2$x"

    invoke-static {p1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onFail(ILjava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public onKeyEvent(II)V
    .locals 3

    int-to-byte p1, p2

    .line 1219
    const-class v0, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p2, -0xc

    if-eq p1, p2, :cond_4

    const/16 p2, -0xb

    if-eq p1, p2, :cond_3

    const/4 p2, -0x4

    if-eq p1, p2, :cond_5

    const/4 p2, -0x3

    const/4 v0, 0x0

    if-eq p1, p2, :cond_2

    const/4 p2, -0x2

    const/4 v1, 0x1

    if-eq p1, p2, :cond_1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 1241
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    iget v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelTemAddr:I

    div-int/lit8 v2, v0, 0x20

    rem-int/lit8 v0, v0, 0x20

    invoke-virtual {p2, v2, v0, p1, v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    goto :goto_0

    .line 1222
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    iget p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelTemAddr:I

    div-int/lit8 v1, p2, 0x20

    rem-int/lit8 p2, p2, 0x20

    invoke-virtual {p1, v1, p2, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->setFocusPos(III)V

    goto :goto_0

    .line 1225
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    iget p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelTemAddr:I

    div-int/lit8 v0, p2, 0x20

    rem-int/lit8 p2, p2, 0x20

    invoke-virtual {p1, v0, p2, v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->setFocusPos(III)V

    goto :goto_0

    .line 1234
    :cond_2
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->switchKeyboard(Z)V

    .line 1235
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->releaseCursor()V

    .line 1236
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusEditPosView:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 1228
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    iget p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelTemAddr:I

    div-int/lit8 v0, p2, 0x20

    rem-int/lit8 p2, p2, 0x20

    const/4 v1, 0x2

    invoke-virtual {p1, v0, p2, v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->setFocusPos(III)V

    goto :goto_0

    .line 1231
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    iget p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBlockSelTemAddr:I

    div-int/lit8 v0, p2, 0x20

    rem-int/lit8 p2, p2, 0x20

    const/4 v1, 0x3

    invoke-virtual {p1, v0, p2, v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->setFocusPos(III)V

    :cond_5
    :goto_0
    return-void
.end method

.method public onMenuItemTap(I)V
    .locals 9

    const/16 v0, 0x110

    const-string v1, "title"

    const-string v2, "orientation"

    const-string v3, "activity_type_key"

    const/4 v4, 0x2

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    goto/16 :goto_0

    .line 1397
    :pswitch_0
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkPin()V

    goto/16 :goto_0

    .line 1390
    :pswitch_1
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x6

    .line 1391
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1392
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockSaveFun()V

    goto/16 :goto_0

    .line 1382
    :pswitch_2
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1383
    invoke-direct {p0, v7}, Lcom/yanhua/femv2/fragment/HexMainFragment;->switchKeyboard(Z)V

    .line 1384
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->releaseCursor()V

    .line 1385
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusEditPosView:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1386
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockEndSelectFun()V

    goto/16 :goto_0

    .line 1374
    :pswitch_3
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1375
    invoke-direct {p0, v7}, Lcom/yanhua/femv2/fragment/HexMainFragment;->switchKeyboard(Z)V

    .line 1376
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->releaseCursor()V

    .line 1377
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mBottomStatusEditPosView:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1378
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockStartSelectFun()V

    goto/16 :goto_0

    .line 1369
    :pswitch_4
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1370
    invoke-direct {p0, v6, v6, v6}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeFillFun(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 1363
    :pswitch_5
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1364
    iput-boolean v8, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isCheckDevData:Z

    .line 1365
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->readDataFromDev()V

    goto/16 :goto_0

    .line 1357
    :pswitch_6
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1358
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1, v4}, Lcom/yanhua/femv2/activity/HexEditorActivity;->exeCheckPin(I)V

    goto/16 :goto_0

    .line 1339
    :pswitch_7
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkLoginState()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1340
    iget p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->friendMsgCount:I

    if-lez p1, :cond_0

    .line 1342
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/yanhua/femv2/activity/tech/SessionListActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    :cond_0
    const/16 p1, 0x9

    .line 1345
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1346
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    const-class v5, Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p1, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1347
    invoke-virtual {p1, v3, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1349
    invoke-virtual {p1, v2, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1350
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f100189

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1351
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_0

    .line 1330
    :pswitch_8
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->needSaveData()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1331
    iput v7, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1332
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showSaveReqDlg()V

    goto/16 :goto_0

    .line 1334
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->doBackPress()V

    goto/16 :goto_0

    .line 1313
    :pswitch_9
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkLoginForShare()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1314
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isBlockSelected:Z

    if-nez p1, :cond_2

    .line 1315
    iput v5, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1316
    invoke-direct {p0, v7}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeSave(Z)V

    .line 1317
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFilePath:Ljava/lang/String;

    .line 1318
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    const-class v5, Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p1, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1319
    invoke-virtual {p1, v3, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1320
    invoke-virtual {p1, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1321
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f1000ed

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1322
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_0

    :cond_2
    const/4 p1, 0x4

    .line 1324
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1325
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockSaveFun()V

    goto/16 :goto_0

    .line 1308
    :pswitch_a
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1309
    invoke-direct {p0, p1, v8}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockSelectFun(IZ)V

    goto/16 :goto_0

    .line 1303
    :pswitch_b
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1304
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeModifyFun(I)V

    goto :goto_0

    .line 1297
    :pswitch_c
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1298
    invoke-direct {p0, v7, v6}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeSaveAsFun(Z[B)V

    const/4 p1, 0x5

    .line 1299
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    goto :goto_0

    .line 1292
    :pswitch_d
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->checkDataForMenu()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1293
    invoke-direct {p0, v8}, Lcom/yanhua/femv2/fragment/HexMainFragment;->exeSave(Z)V

    goto :goto_0

    .line 1280
    :pswitch_e
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->isInBussiness()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1281
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->needSaveData()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1282
    iput v8, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1283
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showSaveReqDlg()V

    goto :goto_0

    .line 1285
    :cond_3
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->readDataFromDev()V

    goto :goto_0

    .line 1288
    :cond_4
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f10040a

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 1272
    :pswitch_f
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->needSaveData()Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p1, 0x3

    .line 1273
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1274
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showSaveReqDlg()V

    goto :goto_0

    .line 1276
    :cond_5
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getLoadFilePath()V

    goto :goto_0

    .line 1264
    :pswitch_10
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->needSaveData()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1265
    iput v4, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->nextStep:I

    .line 1266
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showSaveReqDlg()V

    goto :goto_0

    :cond_6
    const-wide/16 v0, 0x0

    .line 1268
    invoke-direct {p0, v0, v1, v6}, Lcom/yanhua/femv2/fragment/HexMainFragment;->showDevSelectDlg(JLjava/lang/String;)V

    :cond_7
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x100
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onMessage(Lio/rong/imlib/model/Message;IZ)V
    .locals 0

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 278
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    .line 279
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->removeRongCloudListener(Lcom/yanhua/femv2/rongcloud/IRongCloudListener;)V

    .line 280
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

    if-eqz v0, :cond_1

    .line 281
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/HexKeyboard;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isNeedShowKeyboard:Z

    .line 282
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/HexKeyboard;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 247
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    const-wide/16 v0, 0x1f4

    .line 250
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 252
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 254
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isNeedShowKeyboard:Z

    if-eqz v1, :cond_0

    .line 255
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/HexKeyboard;->invalidate()V

    .line 256
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mKeyboard:Lcom/yanhua/femv2/ui/HexKeyboard;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/HexKeyboard;->setVisibility(I)V

    .line 260
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/HexMainFragment$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/HexMainFragment$1;-><init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongIM;->getTotalUnreadCount(Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 273
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->addRongCloudListener(Lcom/yanhua/femv2/rongcloud/IRongCloudListener;)V

    return-void
.end method

.method public onSuccess(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    if-eqz p3, :cond_1

    .line 1406
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_1

    const/16 p3, 0x9

    if-ne p3, p1, :cond_1

    .line 1407
    check-cast p2, Ljava/util/ArrayList;

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->friendMsgCount:I

    .line 1408
    iget p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->friendMsgCount:I

    if-lez p1, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->setFriendTipText(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public openHexEditor(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;)V"
        }
    .end annotation

    .line 1063
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isCheckDevData:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 1064
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isCheckDevData:Z

    const v0, 0x7f100106

    if-eqz p1, :cond_3

    .line 1066
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v2}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1067
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_0

    goto :goto_2

    .line 1071
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1072
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/HexMode;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->hasTheSameContent(Lcom/yanhua/femv2/device/mode/HexMode;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1074
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1079
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f100107

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_3

    .line 1069
    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_3
    return-void

    :cond_4
    if-eqz p1, :cond_8

    const/4 v0, 0x1

    .line 1085
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->enableEditorMenu(Z)V

    .line 1086
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v2, p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->setDatas(Ljava/util/List;)V

    .line 1087
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mHexAdapter:Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v2}, Lcom/yanhua/femv2/adapter/HexAdapter;->notifyDataSetChanged()V

    .line 1088
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    if-eqz v2, :cond_6

    .line 1089
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1090
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getDefFileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 1092
    :cond_5
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->loadFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1093
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->fileNameTv:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1096
    :cond_6
    :goto_4
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/lit8 v1, v1, 0x20

    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    .line 1097
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_7

    .line 1098
    iget v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object p1

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr v1, p1

    iput v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    .line 1100
    :cond_7
    iget p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    .line 1102
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->cancelBlockSelect()V

    goto :goto_5

    :cond_8
    const/4 p1, -0x1

    .line 1105
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->mMaxAddr:I

    :goto_5
    return-void
.end method

.method public setCheckDevData(Z)V
    .locals 0

    .line 372
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->isCheckDevData:Z

    return-void
.end method

.method public setEnableAccessDev(Z)V
    .locals 6

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    .line 1110
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v2, 0x2

    .line 1111
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v0, v4

    const/16 v3, 0x101

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const/16 v3, 0x107

    .line 1112
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v0, v4

    const/16 v3, 0x102

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v0, v4

    .line 1110
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 1113
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1114
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz p1, :cond_0

    const/4 v5, 0x0

    goto :goto_1

    :cond_0
    const/4 v5, 0x2

    :goto_1
    invoke-virtual {v4, v3, v5}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemState(II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setFriendTipText(Ljava/lang/String;)V
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment;->hexMenuView:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->setTipText(Ljava/lang/String;)V

    return-void
.end method
