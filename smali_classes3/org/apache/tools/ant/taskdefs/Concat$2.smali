.class Lorg/apache/tools/ant/taskdefs/Concat$2;
.super Ljava/lang/Object;
.source "Concat.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;)V
    .locals 0

    .line 492
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$2;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    return-void
.end method


# virtual methods
.method public getReader(Ljava/lang/Object;)Ljava/io/Reader;
    .locals 0

    .line 494
    check-cast p1, Ljava/io/Reader;

    return-object p1
.end method
