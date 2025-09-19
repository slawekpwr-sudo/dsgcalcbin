.class Lorg/apache/tools/ant/taskdefs/Touch$2;
.super Ljava/lang/Object;
.source "Touch.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Touch;

.field private final synthetic val$pattern:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Touch;Ljava/lang/String;)V
    .locals 0

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Touch$2;->this$0:Lorg/apache/tools/ant/taskdefs/Touch;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Touch$2;->val$pattern:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFallbackFormat()Ljava/text/DateFormat;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPrimaryFormat()Ljava/text/DateFormat;
    .locals 2

    .line 161
    new-instance v0, Ljava/text/SimpleDateFormat;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Touch$2;->val$pattern:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
