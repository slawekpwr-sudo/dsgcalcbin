.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1$1;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$100(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$200(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Lcom/yanhua/femv2/model/tech/GroupInfo;)V

    return-void
.end method
