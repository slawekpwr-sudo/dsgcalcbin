.class Lio/rong/imkit/plugin/location/SearchLocationActivity$1;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$1;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$1;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$002(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 77
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$1;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$000(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$100(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
