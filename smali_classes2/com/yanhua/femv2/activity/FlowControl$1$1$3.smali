.class Lcom/yanhua/femv2/activity/FlowControl$1$1$3;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/FlowControl$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl$1$1;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1$3;->this$2:Lcom/yanhua/femv2/activity/FlowControl$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheck(Z)V
    .locals 2

    .line 169
    invoke-static {}, Lcom/yanhua/femv2/activity/FlowControl;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "software_self_start"

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    return-void
.end method
