.class Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1$1;
.super Ljava/lang/Object;
.source "VersionChangeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 148
    invoke-static {}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "current_version_number"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 149
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->changeCurrentVersionMode(I)V

    .line 150
    iget-object v0, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/VersionChangeActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->finish()V

    return-void
.end method
