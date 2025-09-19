.class Lcom/yanhua/femv2/utils/IntentWrapper$3;
.super Ljava/lang/Object;
.source "IntentWrapper.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 420
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheck(Z)V
    .locals 2

    .line 423
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v0, "software_self_start"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    return-void
.end method
