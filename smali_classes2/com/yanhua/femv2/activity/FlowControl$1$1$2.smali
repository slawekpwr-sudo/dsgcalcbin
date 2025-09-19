.class Lcom/yanhua/femv2/activity/FlowControl$1$1$2;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;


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

    .line 173
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1$2;->this$2:Lcom/yanhua/femv2/activity/FlowControl$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSureClick(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)V
    .locals 3

    .line 176
    invoke-static {}, Lcom/yanhua/femv2/activity/FlowControl;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "background_run_prompt_time"

    invoke-virtual {p2, v2, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;J)V

    .line 177
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->dismiss()V

    return-void
.end method
