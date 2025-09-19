.class Lcom/yanhua/femv2/fragment/ToolFragment$3$4;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment$3;)V
    .locals 0

    .line 507
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$4;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "CCDP_Web"

    aput-object v2, v0, v1

    .line 510
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 511
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSynnew(Ljava/lang/String;)Z

    return-void
.end method
