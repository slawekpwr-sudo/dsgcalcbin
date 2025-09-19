.class public Lcom/yanhua/femv2/utils/SharedDataManager;
.super Ljava/lang/Object;
.source "SharedDataManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    }
.end annotation


# static fields
.field public static final BACKGROUND_RUN_PROMPT_TIME:Ljava/lang/String; = "background_run_prompt_time"

.field private static final COMMON:Ljava/lang/String; = "COMMON"

.field public static final CURRENT_VERSION_NUMBER:Ljava/lang/String; = "current_version_number"

.field public static final IS_LOGIN_FROM_MEMBER:Ljava/lang/String; = "is_login_from_member"

.field public static final KEY_PRIVACY_AGREEMENT:Ljava/lang/String; = "agreement_accepted"

.field public static final LAST_BIND_DEV_ID_KEY:Ljava/lang/String; = "last_bind_dev_id"

.field public static final LOGIN_TOKEN:Ljava/lang/String; = "login_token"

.field public static final RONG_TOKEN:Ljava/lang/String; = "rong_token"

.field public static final SOFTWARE_SELF_START:Ljava/lang/String; = "software_self_start"

.field public static final SWITCH_SERVER:Ljava/lang/String; = "switch_server"

.field private static mSharedDataManager:Lcom/yanhua/femv2/utils/SharedDataManager;


# instance fields
.field private mSharedDatas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/Context;",
            "Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Lcom/yanhua/femv2/utils/SharedDataManager;

    invoke-direct {v0}, Lcom/yanhua/femv2/utils/SharedDataManager;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/utils/SharedDataManager;->mSharedDataManager:Lcom/yanhua/femv2/utils/SharedDataManager;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/utils/SharedDataManager;->mSharedDatas:Ljava/util/Map;

    return-void
.end method

.method public static crop()Lcom/yanhua/femv2/utils/SharedDataManager;
    .locals 1

    .line 32
    sget-object v0, Lcom/yanhua/femv2/utils/SharedDataManager;->mSharedDataManager:Lcom/yanhua/femv2/utils/SharedDataManager;

    return-object v0
.end method


# virtual methods
.method public getSharedData()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 4

    .line 39
    new-instance v0, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    const-string v2, "COMMON"

    const/4 v3, 0x0

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;-><init>(Lcom/yanhua/femv2/utils/SharedDataManager;Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/SharedDataManager$1;)V

    return-object v0
.end method

.method public getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 3

    .line 36
    new-instance v0, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v1, "COMMON"

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;-><init>(Lcom/yanhua/femv2/utils/SharedDataManager;Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/SharedDataManager$1;)V

    return-object v0
.end method

.method public getSharedData(Landroid/content/Context;Ljava/lang/String;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 2

    .line 44
    new-instance v0, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;-><init>(Lcom/yanhua/femv2/utils/SharedDataManager;Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/SharedDataManager$1;)V

    return-object v0
.end method

.method public removeSharedData(Landroid/content/Context;)V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/utils/SharedDataManager;->mSharedDatas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
