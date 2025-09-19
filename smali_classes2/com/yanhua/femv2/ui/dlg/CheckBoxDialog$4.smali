.class Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$4;
.super Ljava/lang/Object;
.source "CheckBoxDialog.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->show(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$4;->this$0:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 144
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$4;->this$0:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$200(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;->onCheck(Z)V

    return-void
.end method
